import SceneKit
import UIKit

/// Soft HT SoftBalerGateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBalerGateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCAWBlooms(on: root)
        addCAWStems(on: root)
        addCAWLeaves(on: root)
        addCAWBees(on: root)
        addCAWDew(on: root)
        addCAWGrass(on: root)
        addCAWButterfly(on: root)
        addCAWStone(on: root)
        addCAWSoil(on: root)
        addCAWCloth(on: root)
        addCAWBase(on: root)
        addCAWShadow(on: root)
        polishSoftBalerGateMossCrestMaterials(on: root)
    }

    private static func addCAWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCAWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBalerGateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAWStems(on root: SCNNode) {
        if root.childNode(withName: "htCAWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBalerGateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCAWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBalerGateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCAWBees(on root: SCNNode) {
        if root.childNode(withName: "htCAWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBalerGateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAWDew(on root: SCNNode) {
        if root.childNode(withName: "htCAWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBalerGateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCAWGrass(on root: SCNNode) {
        if root.childNode(withName: "htCAWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBalerGateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCAWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCAWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBalerGateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAWStone(on root: SCNNode) {
        if root.childNode(withName: "htCAWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBalerGateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAWSoil(on root: SCNNode) {
        if root.childNode(withName: "htCAWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBalerGateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAWCloth(on root: SCNNode) {
        if root.childNode(withName: "htCAWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBalerGateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAWBase(on root: SCNNode) {
        if root.childNode(withName: "htCAWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBalerGateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAWShadow(on root: SCNNode) {
        if root.childNode(withName: "htCAWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBalerGateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBalerGateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
