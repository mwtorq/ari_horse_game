import SceneKit
import UIKit

/// Soft HT SoftTorxKeySetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTorxKeySetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCVRBlooms(on: root)
        addCVRStems(on: root)
        addCVRLeaves(on: root)
        addCVRBees(on: root)
        addCVRDew(on: root)
        addCVRGrass(on: root)
        addCVRButterfly(on: root)
        addCVRStone(on: root)
        addCVRSoil(on: root)
        addCVRCloth(on: root)
        addCVRBase(on: root)
        addCVRShadow(on: root)
        polishSoftTorxKeySetMossCrestMaterials(on: root)
    }

    private static func addCVRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCVRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTorxKeySetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVRStems(on root: SCNNode) {
        if root.childNode(withName: "htCVRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTorxKeySetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCVRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTorxKeySetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCVRBees(on root: SCNNode) {
        if root.childNode(withName: "htCVRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTorxKeySetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVRDew(on root: SCNNode) {
        if root.childNode(withName: "htCVRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTorxKeySetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCVRGrass(on root: SCNNode) {
        if root.childNode(withName: "htCVRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTorxKeySetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCVRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCVRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTorxKeySetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVRStone(on root: SCNNode) {
        if root.childNode(withName: "htCVRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTorxKeySetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVRSoil(on root: SCNNode) {
        if root.childNode(withName: "htCVRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTorxKeySetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVRCloth(on root: SCNNode) {
        if root.childNode(withName: "htCVRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTorxKeySetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVRBase(on root: SCNNode) {
        if root.childNode(withName: "htCVRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTorxKeySetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVRShadow(on root: SCNNode) {
        if root.childNode(withName: "htCVRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTorxKeySetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTorxKeySetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
