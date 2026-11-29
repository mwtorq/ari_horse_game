import SceneKit
import UIKit

/// Soft HT SoftRavenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRavenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLwqBlooms(on: root)
        addLwqStems(on: root)
        addLwqLeaves(on: root)
        addLwqBees(on: root)
        addLwqDew(on: root)
        addLwqGrass(on: root)
        addLwqButterfly(on: root)
        addLwqStone(on: root)
        addLwqSoil(on: root)
        addLwqCloth(on: root)
        addLwqBase(on: root)
        addLwqShadow(on: root)
        polishSoftRavenMossCrestMaterials(on: root)
    }

    private static func addLwqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLwqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwqBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRavenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLwqStems(on root: SCNNode) {
        if root.childNode(withName: "htLwqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwqStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRavenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLwqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLwqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwqLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRavenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLwqBees(on root: SCNNode) {
        if root.childNode(withName: "htLwqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwqBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRavenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLwqDew(on root: SCNNode) {
        if root.childNode(withName: "htLwqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwqDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRavenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLwqGrass(on root: SCNNode) {
        if root.childNode(withName: "htLwqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwqGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRavenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLwqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLwqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwqButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRavenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLwqStone(on root: SCNNode) {
        if root.childNode(withName: "htLwqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwqStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRavenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLwqSoil(on root: SCNNode) {
        if root.childNode(withName: "htLwqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwqSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRavenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLwqCloth(on root: SCNNode) {
        if root.childNode(withName: "htLwqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwqCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRavenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLwqBase(on root: SCNNode) {
        if root.childNode(withName: "htLwqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwqBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRavenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLwqShadow(on root: SCNNode) {
        if root.childNode(withName: "htLwqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwqShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRavenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRavenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
