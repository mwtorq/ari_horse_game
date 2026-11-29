import SceneKit
import UIKit

/// Soft HT SoftButtonLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButtonLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBuvBlooms(on: root)
        addBuvStems(on: root)
        addBuvLeaves(on: root)
        addBuvBees(on: root)
        addBuvDew(on: root)
        addBuvGrass(on: root)
        addBuvButterfly(on: root)
        addBuvStone(on: root)
        addBuvSoil(on: root)
        addBuvCloth(on: root)
        addBuvBase(on: root)
        addBuvShadow(on: root)
        polishSoftButtonLichenCrestMaterials(on: root)
    }

    private static func addBuvBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBuvBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuvBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softButtonLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBuvStems(on root: SCNNode) {
        if root.childNode(withName: "htBuvStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuvStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softButtonLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBuvLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBuvLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuvLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softButtonLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBuvBees(on root: SCNNode) {
        if root.childNode(withName: "htBuvBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuvBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softButtonLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBuvDew(on root: SCNNode) {
        if root.childNode(withName: "htBuvDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuvDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softButtonLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBuvGrass(on root: SCNNode) {
        if root.childNode(withName: "htBuvGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuvGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softButtonLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBuvButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBuvButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuvButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softButtonLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBuvStone(on root: SCNNode) {
        if root.childNode(withName: "htBuvStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuvStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softButtonLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBuvSoil(on root: SCNNode) {
        if root.childNode(withName: "htBuvSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuvSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softButtonLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBuvCloth(on root: SCNNode) {
        if root.childNode(withName: "htBuvCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuvCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softButtonLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBuvBase(on root: SCNNode) {
        if root.childNode(withName: "htBuvBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuvBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softButtonLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBuvShadow(on root: SCNNode) {
        if root.childNode(withName: "htBuvShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuvShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softButtonLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButtonLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
