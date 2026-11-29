import SceneKit
import UIKit

/// Soft HT SoftBlanketFoalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketFoalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHQVBlooms(on: root)
        addHQVStems(on: root)
        addHQVLeaves(on: root)
        addHQVBees(on: root)
        addHQVDew(on: root)
        addHQVGrass(on: root)
        addHQVButterfly(on: root)
        addHQVStone(on: root)
        addHQVSoil(on: root)
        addHQVCloth(on: root)
        addHQVBase(on: root)
        addHQVShadow(on: root)
        polishSoftBlanketFoalMossCrestMaterials(on: root)
    }

    private static func addHQVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHQVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketFoalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQVStems(on root: SCNNode) {
        if root.childNode(withName: "htHQVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketFoalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHQVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketFoalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHQVBees(on root: SCNNode) {
        if root.childNode(withName: "htHQVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketFoalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQVDew(on root: SCNNode) {
        if root.childNode(withName: "htHQVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketFoalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHQVGrass(on root: SCNNode) {
        if root.childNode(withName: "htHQVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketFoalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHQVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHQVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketFoalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQVStone(on root: SCNNode) {
        if root.childNode(withName: "htHQVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketFoalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQVSoil(on root: SCNNode) {
        if root.childNode(withName: "htHQVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBlanketFoalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQVCloth(on root: SCNNode) {
        if root.childNode(withName: "htHQVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBlanketFoalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQVBase(on root: SCNNode) {
        if root.childNode(withName: "htHQVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBlanketFoalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQVShadow(on root: SCNNode) {
        if root.childNode(withName: "htHQVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBlanketFoalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketFoalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
