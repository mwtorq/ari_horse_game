import SceneKit
import UIKit

/// Soft HT SoftMartingaleSnapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleSnapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHXRBlooms(on: root)
        addHXRStems(on: root)
        addHXRLeaves(on: root)
        addHXRBees(on: root)
        addHXRDew(on: root)
        addHXRGrass(on: root)
        addHXRButterfly(on: root)
        addHXRStone(on: root)
        addHXRSoil(on: root)
        addHXRCloth(on: root)
        addHXRBase(on: root)
        addHXRShadow(on: root)
        polishSoftMartingaleSnapMossCrestMaterials(on: root)
    }

    private static func addHXRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHXRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleSnapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXRStems(on root: SCNNode) {
        if root.childNode(withName: "htHXRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleSnapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHXRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleSnapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHXRBees(on root: SCNNode) {
        if root.childNode(withName: "htHXRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleSnapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXRDew(on root: SCNNode) {
        if root.childNode(withName: "htHXRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleSnapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHXRGrass(on root: SCNNode) {
        if root.childNode(withName: "htHXRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleSnapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHXRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHXRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleSnapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXRStone(on root: SCNNode) {
        if root.childNode(withName: "htHXRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleSnapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXRSoil(on root: SCNNode) {
        if root.childNode(withName: "htHXRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMartingaleSnapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXRCloth(on root: SCNNode) {
        if root.childNode(withName: "htHXRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMartingaleSnapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXRBase(on root: SCNNode) {
        if root.childNode(withName: "htHXRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMartingaleSnapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXRShadow(on root: SCNNode) {
        if root.childNode(withName: "htHXRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMartingaleSnapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleSnapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
