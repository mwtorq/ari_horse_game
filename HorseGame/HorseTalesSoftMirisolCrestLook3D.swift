import SceneKit
import UIKit

/// Soft HT SoftMirisolCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMirisolCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMrsBlooms(on: root)
        addMrsStems(on: root)
        addMrsLeaves(on: root)
        addMrsBees(on: root)
        addMrsDew(on: root)
        addMrsGrass(on: root)
        addMrsButterfly(on: root)
        addMrsStone(on: root)
        addMrsSoil(on: root)
        addMrsCloth(on: root)
        addMrsBase(on: root)
        addMrsShadow(on: root)
        polishSoftMirisolCrestMaterials(on: root)
    }

    private static func addMrsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMrsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrsBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMirisolCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMrsStems(on root: SCNNode) {
        if root.childNode(withName: "htMrsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrsStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMirisolCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMrsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMrsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrsLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMirisolCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMrsBees(on root: SCNNode) {
        if root.childNode(withName: "htMrsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrsBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMirisolCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMrsDew(on root: SCNNode) {
        if root.childNode(withName: "htMrsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrsDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMirisolCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMrsGrass(on root: SCNNode) {
        if root.childNode(withName: "htMrsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrsGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMirisolCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMrsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMrsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrsButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMirisolCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMrsStone(on root: SCNNode) {
        if root.childNode(withName: "htMrsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrsStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMirisolCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMrsSoil(on root: SCNNode) {
        if root.childNode(withName: "htMrsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrsSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMirisolCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMrsCloth(on root: SCNNode) {
        if root.childNode(withName: "htMrsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrsCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMirisolCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMrsBase(on root: SCNNode) {
        if root.childNode(withName: "htMrsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrsBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMirisolCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMrsShadow(on root: SCNNode) {
        if root.childNode(withName: "htMrsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrsShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMirisolCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMirisolCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
