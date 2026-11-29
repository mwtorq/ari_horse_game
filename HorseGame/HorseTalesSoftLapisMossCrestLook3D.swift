import SceneKit
import UIKit

/// Soft HT SoftLapisMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLapisMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCbqBlooms(on: root)
        addCbqStems(on: root)
        addCbqLeaves(on: root)
        addCbqBees(on: root)
        addCbqDew(on: root)
        addCbqGrass(on: root)
        addCbqButterfly(on: root)
        addCbqStone(on: root)
        addCbqSoil(on: root)
        addCbqCloth(on: root)
        addCbqBase(on: root)
        addCbqShadow(on: root)
        polishSoftLapisMossCrestMaterials(on: root)
    }

    private static func addCbqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCbqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbqBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLapisMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbqStems(on root: SCNNode) {
        if root.childNode(withName: "htCbqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbqStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLapisMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCbqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCbqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbqLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLapisMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCbqBees(on root: SCNNode) {
        if root.childNode(withName: "htCbqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbqBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLapisMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbqDew(on root: SCNNode) {
        if root.childNode(withName: "htCbqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbqDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLapisMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCbqGrass(on root: SCNNode) {
        if root.childNode(withName: "htCbqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbqGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLapisMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCbqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCbqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbqButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLapisMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbqStone(on root: SCNNode) {
        if root.childNode(withName: "htCbqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbqStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLapisMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCbqSoil(on root: SCNNode) {
        if root.childNode(withName: "htCbqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbqSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLapisMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbqCloth(on root: SCNNode) {
        if root.childNode(withName: "htCbqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbqCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLapisMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbqBase(on root: SCNNode) {
        if root.childNode(withName: "htCbqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbqBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLapisMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbqShadow(on root: SCNNode) {
        if root.childNode(withName: "htCbqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbqShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLapisMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLapisMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
