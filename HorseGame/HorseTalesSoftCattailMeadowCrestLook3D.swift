import SceneKit
import UIKit

/// Soft HT SoftCattailMeadowCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCattailMeadowCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCtoBlooms(on: root)
        addCtoStems(on: root)
        addCtoLeaves(on: root)
        addCtoBees(on: root)
        addCtoDew(on: root)
        addCtoGrass(on: root)
        addCtoButterfly(on: root)
        addCtoStone(on: root)
        addCtoSoil(on: root)
        addCtoCloth(on: root)
        addCtoBase(on: root)
        addCtoShadow(on: root)
        polishSoftCattailMeadowCrestMaterials(on: root)
    }

    private static func addCtoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCtoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtoBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCattailMeadowCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtoStems(on root: SCNNode) {
        if root.childNode(withName: "htCtoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtoStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCattailMeadowCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCtoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCtoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtoLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCattailMeadowCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCtoBees(on root: SCNNode) {
        if root.childNode(withName: "htCtoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtoBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCattailMeadowCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtoDew(on root: SCNNode) {
        if root.childNode(withName: "htCtoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtoDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCattailMeadowCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCtoGrass(on root: SCNNode) {
        if root.childNode(withName: "htCtoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtoGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCattailMeadowCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCtoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCtoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtoButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCattailMeadowCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtoStone(on root: SCNNode) {
        if root.childNode(withName: "htCtoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtoStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCattailMeadowCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCtoSoil(on root: SCNNode) {
        if root.childNode(withName: "htCtoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtoSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCattailMeadowCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtoCloth(on root: SCNNode) {
        if root.childNode(withName: "htCtoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtoCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCattailMeadowCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtoBase(on root: SCNNode) {
        if root.childNode(withName: "htCtoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtoBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCattailMeadowCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtoShadow(on root: SCNNode) {
        if root.childNode(withName: "htCtoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtoShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCattailMeadowCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCattailMeadowCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
