import SceneKit
import UIKit

/// Soft HT SoftJuncoMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJuncoMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRwqBlooms(on: root)
        addRwqStems(on: root)
        addRwqLeaves(on: root)
        addRwqBees(on: root)
        addRwqDew(on: root)
        addRwqGrass(on: root)
        addRwqButterfly(on: root)
        addRwqStone(on: root)
        addRwqSoil(on: root)
        addRwqCloth(on: root)
        addRwqBase(on: root)
        addRwqShadow(on: root)
        polishSoftJuncoMossCrestMaterials(on: root)
    }

    private static func addRwqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRwqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwqBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softJuncoMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRwqStems(on root: SCNNode) {
        if root.childNode(withName: "htRwqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwqStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softJuncoMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRwqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRwqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwqLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softJuncoMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRwqBees(on root: SCNNode) {
        if root.childNode(withName: "htRwqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwqBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softJuncoMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRwqDew(on root: SCNNode) {
        if root.childNode(withName: "htRwqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwqDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softJuncoMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRwqGrass(on root: SCNNode) {
        if root.childNode(withName: "htRwqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwqGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softJuncoMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRwqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRwqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwqButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softJuncoMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRwqStone(on root: SCNNode) {
        if root.childNode(withName: "htRwqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwqStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softJuncoMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRwqSoil(on root: SCNNode) {
        if root.childNode(withName: "htRwqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwqSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJuncoMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRwqCloth(on root: SCNNode) {
        if root.childNode(withName: "htRwqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwqCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJuncoMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRwqBase(on root: SCNNode) {
        if root.childNode(withName: "htRwqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwqBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJuncoMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRwqShadow(on root: SCNNode) {
        if root.childNode(withName: "htRwqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwqShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJuncoMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJuncoMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
