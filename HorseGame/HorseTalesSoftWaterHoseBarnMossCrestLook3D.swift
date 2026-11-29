import SceneKit
import UIKit

/// Soft HT SoftWaterHoseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterHoseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGWOBlooms(on: root)
        addGWOStems(on: root)
        addGWOLeaves(on: root)
        addGWOBees(on: root)
        addGWODew(on: root)
        addGWOGrass(on: root)
        addGWOButterfly(on: root)
        addGWOStone(on: root)
        addGWOSoil(on: root)
        addGWOCloth(on: root)
        addGWOBase(on: root)
        addGWOShadow(on: root)
        polishSoftWaterHoseBarnMossCrestMaterials(on: root)
    }

    private static func addGWOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGWOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterHoseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWOStems(on root: SCNNode) {
        if root.childNode(withName: "htGWOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterHoseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGWOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterHoseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGWOBees(on root: SCNNode) {
        if root.childNode(withName: "htGWOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterHoseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWODew(on root: SCNNode) {
        if root.childNode(withName: "htGWODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterHoseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGWOGrass(on root: SCNNode) {
        if root.childNode(withName: "htGWOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterHoseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGWOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGWOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterHoseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWOStone(on root: SCNNode) {
        if root.childNode(withName: "htGWOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterHoseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWOSoil(on root: SCNNode) {
        if root.childNode(withName: "htGWOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaterHoseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWOCloth(on root: SCNNode) {
        if root.childNode(withName: "htGWOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaterHoseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWOBase(on root: SCNNode) {
        if root.childNode(withName: "htGWOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaterHoseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWOShadow(on root: SCNNode) {
        if root.childNode(withName: "htGWOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaterHoseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterHoseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
