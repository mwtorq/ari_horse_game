import SceneKit
import UIKit

/// Soft HT SoftDepressedCenterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDepressedCenterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDJUBlooms(on: root)
        addDJUStems(on: root)
        addDJULeaves(on: root)
        addDJUBees(on: root)
        addDJUDew(on: root)
        addDJUGrass(on: root)
        addDJUButterfly(on: root)
        addDJUStone(on: root)
        addDJUSoil(on: root)
        addDJUCloth(on: root)
        addDJUBase(on: root)
        addDJUShadow(on: root)
        polishSoftDepressedCenterMossCrestMaterials(on: root)
    }

    private static func addDJUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDJUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDepressedCenterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJUStems(on root: SCNNode) {
        if root.childNode(withName: "htDJUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDepressedCenterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJULeaves(on root: SCNNode) {
        if root.childNode(withName: "htDJULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDepressedCenterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDJUBees(on root: SCNNode) {
        if root.childNode(withName: "htDJUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDepressedCenterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJUDew(on root: SCNNode) {
        if root.childNode(withName: "htDJUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDepressedCenterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDJUGrass(on root: SCNNode) {
        if root.childNode(withName: "htDJUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDepressedCenterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDJUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDJUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDepressedCenterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJUStone(on root: SCNNode) {
        if root.childNode(withName: "htDJUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDepressedCenterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJUSoil(on root: SCNNode) {
        if root.childNode(withName: "htDJUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDepressedCenterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJUCloth(on root: SCNNode) {
        if root.childNode(withName: "htDJUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDepressedCenterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJUBase(on root: SCNNode) {
        if root.childNode(withName: "htDJUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDepressedCenterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJUShadow(on root: SCNNode) {
        if root.childNode(withName: "htDJUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDepressedCenterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDepressedCenterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
