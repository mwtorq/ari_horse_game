import SceneKit
import UIKit

/// Soft HT SoftThreadCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJZIBlooms(on: root)
        addJZIStems(on: root)
        addJZILeaves(on: root)
        addJZIBees(on: root)
        addJZIDew(on: root)
        addJZIGrass(on: root)
        addJZIButterfly(on: root)
        addJZIStone(on: root)
        addJZISoil(on: root)
        addJZICloth(on: root)
        addJZIBase(on: root)
        addJZIShadow(on: root)
        polishSoftThreadCaseBarnMossCrestMaterials(on: root)
    }

    private static func addJZIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJZIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZIStems(on root: SCNNode) {
        if root.childNode(withName: "htJZIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZILeaves(on root: SCNNode) {
        if root.childNode(withName: "htJZILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJZIBees(on root: SCNNode) {
        if root.childNode(withName: "htJZIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZIDew(on root: SCNNode) {
        if root.childNode(withName: "htJZIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJZIGrass(on root: SCNNode) {
        if root.childNode(withName: "htJZIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJZIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJZIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZIStone(on root: SCNNode) {
        if root.childNode(withName: "htJZIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZISoil(on root: SCNNode) {
        if root.childNode(withName: "htJZISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThreadCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZICloth(on root: SCNNode) {
        if root.childNode(withName: "htJZICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThreadCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZIBase(on root: SCNNode) {
        if root.childNode(withName: "htJZIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThreadCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZIShadow(on root: SCNNode) {
        if root.childNode(withName: "htJZIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThreadCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
