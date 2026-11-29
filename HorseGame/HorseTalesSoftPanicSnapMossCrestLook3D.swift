import SceneKit
import UIKit

/// Soft HT SoftPanicSnapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPanicSnapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCOMBlooms(on: root)
        addCOMStems(on: root)
        addCOMLeaves(on: root)
        addCOMBees(on: root)
        addCOMDew(on: root)
        addCOMGrass(on: root)
        addCOMButterfly(on: root)
        addCOMStone(on: root)
        addCOMSoil(on: root)
        addCOMCloth(on: root)
        addCOMBase(on: root)
        addCOMShadow(on: root)
        polishSoftPanicSnapMossCrestMaterials(on: root)
    }

    private static func addCOMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCOMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPanicSnapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOMStems(on root: SCNNode) {
        if root.childNode(withName: "htCOMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPanicSnapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCOMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPanicSnapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCOMBees(on root: SCNNode) {
        if root.childNode(withName: "htCOMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPanicSnapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOMDew(on root: SCNNode) {
        if root.childNode(withName: "htCOMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPanicSnapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCOMGrass(on root: SCNNode) {
        if root.childNode(withName: "htCOMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPanicSnapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCOMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCOMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPanicSnapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOMStone(on root: SCNNode) {
        if root.childNode(withName: "htCOMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPanicSnapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOMSoil(on root: SCNNode) {
        if root.childNode(withName: "htCOMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPanicSnapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOMCloth(on root: SCNNode) {
        if root.childNode(withName: "htCOMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPanicSnapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOMBase(on root: SCNNode) {
        if root.childNode(withName: "htCOMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPanicSnapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOMShadow(on root: SCNNode) {
        if root.childNode(withName: "htCOMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPanicSnapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPanicSnapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
