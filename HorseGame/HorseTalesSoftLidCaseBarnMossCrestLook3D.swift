import SceneKit
import UIKit

/// Soft HT SoftLidCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKAOBlooms(on: root)
        addKAOStems(on: root)
        addKAOLeaves(on: root)
        addKAOBees(on: root)
        addKAODew(on: root)
        addKAOGrass(on: root)
        addKAOButterfly(on: root)
        addKAOStone(on: root)
        addKAOSoil(on: root)
        addKAOCloth(on: root)
        addKAOBase(on: root)
        addKAOShadow(on: root)
        polishSoftLidCaseBarnMossCrestMaterials(on: root)
    }

    private static func addKAOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKAOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAOStems(on root: SCNNode) {
        if root.childNode(withName: "htKAOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKAOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKAOBees(on root: SCNNode) {
        if root.childNode(withName: "htKAOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAODew(on root: SCNNode) {
        if root.childNode(withName: "htKAODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKAOGrass(on root: SCNNode) {
        if root.childNode(withName: "htKAOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKAOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKAOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAOStone(on root: SCNNode) {
        if root.childNode(withName: "htKAOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAOSoil(on root: SCNNode) {
        if root.childNode(withName: "htKAOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLidCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAOCloth(on root: SCNNode) {
        if root.childNode(withName: "htKAOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLidCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAOBase(on root: SCNNode) {
        if root.childNode(withName: "htKAOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLidCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAOShadow(on root: SCNNode) {
        if root.childNode(withName: "htKAOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLidCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
