import SceneKit
import UIKit

/// Soft HT SoftHoneyJarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoneyJarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUeqBlooms(on: root)
        addUeqStems(on: root)
        addUeqLeaves(on: root)
        addUeqBees(on: root)
        addUeqDew(on: root)
        addUeqGrass(on: root)
        addUeqButterfly(on: root)
        addUeqStone(on: root)
        addUeqSoil(on: root)
        addUeqCloth(on: root)
        addUeqBase(on: root)
        addUeqShadow(on: root)
        polishSoftHoneyJarMossCrestMaterials(on: root)
    }

    private static func addUeqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUeqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUeqBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoneyJarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUeqStems(on root: SCNNode) {
        if root.childNode(withName: "htUeqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUeqStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoneyJarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUeqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUeqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUeqLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoneyJarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUeqBees(on root: SCNNode) {
        if root.childNode(withName: "htUeqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUeqBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoneyJarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUeqDew(on root: SCNNode) {
        if root.childNode(withName: "htUeqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUeqDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoneyJarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUeqGrass(on root: SCNNode) {
        if root.childNode(withName: "htUeqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUeqGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoneyJarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUeqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUeqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUeqButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoneyJarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUeqStone(on root: SCNNode) {
        if root.childNode(withName: "htUeqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUeqStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoneyJarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUeqSoil(on root: SCNNode) {
        if root.childNode(withName: "htUeqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUeqSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoneyJarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUeqCloth(on root: SCNNode) {
        if root.childNode(withName: "htUeqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUeqCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoneyJarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUeqBase(on root: SCNNode) {
        if root.childNode(withName: "htUeqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUeqBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoneyJarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUeqShadow(on root: SCNNode) {
        if root.childNode(withName: "htUeqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUeqShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoneyJarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoneyJarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
