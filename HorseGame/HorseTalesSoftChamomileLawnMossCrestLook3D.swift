import SceneKit
import UIKit

/// Soft HT SoftChamomileLawnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChamomileLawnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNteBlooms(on: root)
        addNteStems(on: root)
        addNteLeaves(on: root)
        addNteBees(on: root)
        addNteDew(on: root)
        addNteGrass(on: root)
        addNteButterfly(on: root)
        addNteStone(on: root)
        addNteSoil(on: root)
        addNteCloth(on: root)
        addNteBase(on: root)
        addNteShadow(on: root)
        polishSoftChamomileLawnMossCrestMaterials(on: root)
    }

    private static func addNteBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNteBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNteBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softChamomileLawnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNteStems(on root: SCNNode) {
        if root.childNode(withName: "htNteStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNteStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softChamomileLawnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNteLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNteLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNteLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softChamomileLawnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNteBees(on root: SCNNode) {
        if root.childNode(withName: "htNteBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNteBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softChamomileLawnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNteDew(on root: SCNNode) {
        if root.childNode(withName: "htNteDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNteDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softChamomileLawnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNteGrass(on root: SCNNode) {
        if root.childNode(withName: "htNteGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNteGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softChamomileLawnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNteButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNteButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNteButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softChamomileLawnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNteStone(on root: SCNNode) {
        if root.childNode(withName: "htNteStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNteStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softChamomileLawnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNteSoil(on root: SCNNode) {
        if root.childNode(withName: "htNteSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNteSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChamomileLawnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNteCloth(on root: SCNNode) {
        if root.childNode(withName: "htNteCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNteCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChamomileLawnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNteBase(on root: SCNNode) {
        if root.childNode(withName: "htNteBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNteBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChamomileLawnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNteShadow(on root: SCNNode) {
        if root.childNode(withName: "htNteShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNteShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChamomileLawnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChamomileLawnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
