import SceneKit
import UIKit

/// Soft HT SoftDryerRefrigMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDryerRefrigMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEMOBlooms(on: root)
        addEMOStems(on: root)
        addEMOLeaves(on: root)
        addEMOBees(on: root)
        addEMODew(on: root)
        addEMOGrass(on: root)
        addEMOButterfly(on: root)
        addEMOStone(on: root)
        addEMOSoil(on: root)
        addEMOCloth(on: root)
        addEMOBase(on: root)
        addEMOShadow(on: root)
        polishSoftDryerRefrigMossCrestMaterials(on: root)
    }

    private static func addEMOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEMOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDryerRefrigMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMOStems(on root: SCNNode) {
        if root.childNode(withName: "htEMOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDryerRefrigMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEMOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDryerRefrigMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEMOBees(on root: SCNNode) {
        if root.childNode(withName: "htEMOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDryerRefrigMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMODew(on root: SCNNode) {
        if root.childNode(withName: "htEMODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDryerRefrigMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEMOGrass(on root: SCNNode) {
        if root.childNode(withName: "htEMOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDryerRefrigMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEMOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEMOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDryerRefrigMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMOStone(on root: SCNNode) {
        if root.childNode(withName: "htEMOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDryerRefrigMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMOSoil(on root: SCNNode) {
        if root.childNode(withName: "htEMOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDryerRefrigMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMOCloth(on root: SCNNode) {
        if root.childNode(withName: "htEMOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDryerRefrigMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMOBase(on root: SCNNode) {
        if root.childNode(withName: "htEMOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDryerRefrigMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMOShadow(on root: SCNNode) {
        if root.childNode(withName: "htEMOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDryerRefrigMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDryerRefrigMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
