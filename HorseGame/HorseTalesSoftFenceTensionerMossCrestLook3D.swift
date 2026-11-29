import SceneKit
import UIKit

/// Soft HT SoftFenceTensionerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceTensionerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGVRBlooms(on: root)
        addGVRStems(on: root)
        addGVRLeaves(on: root)
        addGVRBees(on: root)
        addGVRDew(on: root)
        addGVRGrass(on: root)
        addGVRButterfly(on: root)
        addGVRStone(on: root)
        addGVRSoil(on: root)
        addGVRCloth(on: root)
        addGVRBase(on: root)
        addGVRShadow(on: root)
        polishSoftFenceTensionerMossCrestMaterials(on: root)
    }

    private static func addGVRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGVRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceTensionerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVRStems(on root: SCNNode) {
        if root.childNode(withName: "htGVRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceTensionerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGVRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceTensionerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGVRBees(on root: SCNNode) {
        if root.childNode(withName: "htGVRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceTensionerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVRDew(on root: SCNNode) {
        if root.childNode(withName: "htGVRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceTensionerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGVRGrass(on root: SCNNode) {
        if root.childNode(withName: "htGVRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceTensionerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGVRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGVRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceTensionerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVRStone(on root: SCNNode) {
        if root.childNode(withName: "htGVRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceTensionerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVRSoil(on root: SCNNode) {
        if root.childNode(withName: "htGVRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenceTensionerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVRCloth(on root: SCNNode) {
        if root.childNode(withName: "htGVRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenceTensionerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVRBase(on root: SCNNode) {
        if root.childNode(withName: "htGVRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenceTensionerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVRShadow(on root: SCNNode) {
        if root.childNode(withName: "htGVRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenceTensionerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceTensionerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
