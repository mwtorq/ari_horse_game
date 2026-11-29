import SceneKit
import UIKit

/// Soft HT SoftDockPostMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDockPostMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEmxBlooms(on: root)
        addEmxStems(on: root)
        addEmxLeaves(on: root)
        addEmxBees(on: root)
        addEmxDew(on: root)
        addEmxGrass(on: root)
        addEmxButterfly(on: root)
        addEmxStone(on: root)
        addEmxSoil(on: root)
        addEmxCloth(on: root)
        addEmxBase(on: root)
        addEmxShadow(on: root)
        polishSoftDockPostMossCrestMaterials(on: root)
    }

    private static func addEmxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEmxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmxBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDockPostMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEmxStems(on root: SCNNode) {
        if root.childNode(withName: "htEmxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmxStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDockPostMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEmxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEmxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmxLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDockPostMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEmxBees(on root: SCNNode) {
        if root.childNode(withName: "htEmxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmxBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDockPostMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEmxDew(on root: SCNNode) {
        if root.childNode(withName: "htEmxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmxDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDockPostMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEmxGrass(on root: SCNNode) {
        if root.childNode(withName: "htEmxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmxGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDockPostMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEmxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEmxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmxButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDockPostMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEmxStone(on root: SCNNode) {
        if root.childNode(withName: "htEmxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmxStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDockPostMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEmxSoil(on root: SCNNode) {
        if root.childNode(withName: "htEmxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmxSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDockPostMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEmxCloth(on root: SCNNode) {
        if root.childNode(withName: "htEmxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmxCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDockPostMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEmxBase(on root: SCNNode) {
        if root.childNode(withName: "htEmxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmxBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDockPostMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEmxShadow(on root: SCNNode) {
        if root.childNode(withName: "htEmxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmxShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDockPostMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDockPostMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
