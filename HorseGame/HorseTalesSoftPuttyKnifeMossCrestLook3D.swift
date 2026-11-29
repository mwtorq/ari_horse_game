import SceneKit
import UIKit

/// Soft HT SoftPuttyKnifeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPuttyKnifeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDGCBlooms(on: root)
        addDGCStems(on: root)
        addDGCLeaves(on: root)
        addDGCBees(on: root)
        addDGCDew(on: root)
        addDGCGrass(on: root)
        addDGCButterfly(on: root)
        addDGCStone(on: root)
        addDGCSoil(on: root)
        addDGCCloth(on: root)
        addDGCBase(on: root)
        addDGCShadow(on: root)
        polishSoftPuttyKnifeMossCrestMaterials(on: root)
    }

    private static func addDGCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDGCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPuttyKnifeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGCStems(on root: SCNNode) {
        if root.childNode(withName: "htDGCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPuttyKnifeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDGCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPuttyKnifeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDGCBees(on root: SCNNode) {
        if root.childNode(withName: "htDGCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPuttyKnifeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGCDew(on root: SCNNode) {
        if root.childNode(withName: "htDGCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPuttyKnifeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDGCGrass(on root: SCNNode) {
        if root.childNode(withName: "htDGCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPuttyKnifeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDGCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDGCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPuttyKnifeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGCStone(on root: SCNNode) {
        if root.childNode(withName: "htDGCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPuttyKnifeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGCSoil(on root: SCNNode) {
        if root.childNode(withName: "htDGCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPuttyKnifeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGCCloth(on root: SCNNode) {
        if root.childNode(withName: "htDGCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPuttyKnifeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGCBase(on root: SCNNode) {
        if root.childNode(withName: "htDGCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPuttyKnifeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGCShadow(on root: SCNNode) {
        if root.childNode(withName: "htDGCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPuttyKnifeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPuttyKnifeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
