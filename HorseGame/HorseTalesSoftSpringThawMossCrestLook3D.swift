import SceneKit
import UIKit

/// Soft HT SoftSpringThawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpringThawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMbsBlooms(on: root)
        addMbsStems(on: root)
        addMbsLeaves(on: root)
        addMbsBees(on: root)
        addMbsDew(on: root)
        addMbsGrass(on: root)
        addMbsButterfly(on: root)
        addMbsStone(on: root)
        addMbsSoil(on: root)
        addMbsCloth(on: root)
        addMbsBase(on: root)
        addMbsShadow(on: root)
        polishSoftSpringThawMossCrestMaterials(on: root)
    }

    private static func addMbsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMbsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbsBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpringThawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbsStems(on root: SCNNode) {
        if root.childNode(withName: "htMbsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbsStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpringThawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMbsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMbsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbsLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpringThawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMbsBees(on root: SCNNode) {
        if root.childNode(withName: "htMbsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbsBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpringThawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbsDew(on root: SCNNode) {
        if root.childNode(withName: "htMbsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbsDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpringThawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMbsGrass(on root: SCNNode) {
        if root.childNode(withName: "htMbsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbsGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpringThawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMbsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMbsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbsButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpringThawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbsStone(on root: SCNNode) {
        if root.childNode(withName: "htMbsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbsStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpringThawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMbsSoil(on root: SCNNode) {
        if root.childNode(withName: "htMbsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbsSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpringThawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbsCloth(on root: SCNNode) {
        if root.childNode(withName: "htMbsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbsCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpringThawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbsBase(on root: SCNNode) {
        if root.childNode(withName: "htMbsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbsBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpringThawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbsShadow(on root: SCNNode) {
        if root.childNode(withName: "htMbsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbsShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpringThawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpringThawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
