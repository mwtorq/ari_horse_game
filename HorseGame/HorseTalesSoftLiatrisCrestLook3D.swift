import SceneKit
import UIKit

/// Soft HT SoftLiatrisCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLiatrisCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLicBlooms(on: root)
        addLicStems(on: root)
        addLicLeaves(on: root)
        addLicBees(on: root)
        addLicDew(on: root)
        addLicGrass(on: root)
        addLicButterfly(on: root)
        addLicStone(on: root)
        addLicSoil(on: root)
        addLicCloth(on: root)
        addLicBase(on: root)
        addLicShadow(on: root)
        polishSoftLiatrisCrestMaterials(on: root)
    }

    private static func addLicBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLicBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLicBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLiatrisCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLicStems(on root: SCNNode) {
        if root.childNode(withName: "htLicStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLicStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLiatrisCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLicLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLicLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLicLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLiatrisCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLicBees(on root: SCNNode) {
        if root.childNode(withName: "htLicBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLicBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLiatrisCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLicDew(on root: SCNNode) {
        if root.childNode(withName: "htLicDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLicDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLiatrisCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLicGrass(on root: SCNNode) {
        if root.childNode(withName: "htLicGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLicGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLiatrisCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLicButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLicButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLicButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLiatrisCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLicStone(on root: SCNNode) {
        if root.childNode(withName: "htLicStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLicStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLiatrisCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLicSoil(on root: SCNNode) {
        if root.childNode(withName: "htLicSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLicSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLiatrisCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLicCloth(on root: SCNNode) {
        if root.childNode(withName: "htLicCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLicCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLiatrisCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLicBase(on root: SCNNode) {
        if root.childNode(withName: "htLicBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLicBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLiatrisCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLicShadow(on root: SCNNode) {
        if root.childNode(withName: "htLicShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLicShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLiatrisCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLiatrisCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
