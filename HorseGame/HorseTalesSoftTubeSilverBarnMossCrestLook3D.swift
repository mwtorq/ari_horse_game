import SceneKit
import UIKit

/// Soft HT SoftTubeSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJRDBlooms(on: root)
        addJRDStems(on: root)
        addJRDLeaves(on: root)
        addJRDBees(on: root)
        addJRDDew(on: root)
        addJRDGrass(on: root)
        addJRDButterfly(on: root)
        addJRDStone(on: root)
        addJRDSoil(on: root)
        addJRDCloth(on: root)
        addJRDBase(on: root)
        addJRDShadow(on: root)
        polishSoftTubeSilverBarnMossCrestMaterials(on: root)
    }

    private static func addJRDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJRDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRDStems(on root: SCNNode) {
        if root.childNode(withName: "htJRDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJRDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJRDBees(on root: SCNNode) {
        if root.childNode(withName: "htJRDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRDDew(on root: SCNNode) {
        if root.childNode(withName: "htJRDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJRDGrass(on root: SCNNode) {
        if root.childNode(withName: "htJRDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJRDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJRDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRDStone(on root: SCNNode) {
        if root.childNode(withName: "htJRDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRDSoil(on root: SCNNode) {
        if root.childNode(withName: "htJRDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTubeSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRDCloth(on root: SCNNode) {
        if root.childNode(withName: "htJRDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTubeSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRDBase(on root: SCNNode) {
        if root.childNode(withName: "htJRDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTubeSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRDShadow(on root: SCNNode) {
        if root.childNode(withName: "htJRDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTubeSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
