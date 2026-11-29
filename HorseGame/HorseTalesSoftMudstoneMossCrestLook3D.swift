import SceneKit
import UIKit

/// Soft HT SoftMudstoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMudstoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMguBlooms(on: root)
        addMguStems(on: root)
        addMguLeaves(on: root)
        addMguBees(on: root)
        addMguDew(on: root)
        addMguGrass(on: root)
        addMguButterfly(on: root)
        addMguStone(on: root)
        addMguSoil(on: root)
        addMguCloth(on: root)
        addMguBase(on: root)
        addMguShadow(on: root)
        polishSoftMudstoneMossCrestMaterials(on: root)
    }

    private static func addMguBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMguBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMguBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMudstoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMguStems(on root: SCNNode) {
        if root.childNode(withName: "htMguStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMguStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMudstoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMguLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMguLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMguLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMudstoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMguBees(on root: SCNNode) {
        if root.childNode(withName: "htMguBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMguBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMudstoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMguDew(on root: SCNNode) {
        if root.childNode(withName: "htMguDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMguDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMudstoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMguGrass(on root: SCNNode) {
        if root.childNode(withName: "htMguGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMguGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMudstoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMguButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMguButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMguButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMudstoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMguStone(on root: SCNNode) {
        if root.childNode(withName: "htMguStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMguStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMudstoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMguSoil(on root: SCNNode) {
        if root.childNode(withName: "htMguSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMguSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMudstoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMguCloth(on root: SCNNode) {
        if root.childNode(withName: "htMguCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMguCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMudstoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMguBase(on root: SCNNode) {
        if root.childNode(withName: "htMguBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMguBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMudstoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMguShadow(on root: SCNNode) {
        if root.childNode(withName: "htMguShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMguShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMudstoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMudstoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
