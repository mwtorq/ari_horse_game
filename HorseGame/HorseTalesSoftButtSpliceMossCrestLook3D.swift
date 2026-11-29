import SceneKit
import UIKit

/// Soft HT SoftButtSpliceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButtSpliceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEECBlooms(on: root)
        addEECStems(on: root)
        addEECLeaves(on: root)
        addEECBees(on: root)
        addEECDew(on: root)
        addEECGrass(on: root)
        addEECButterfly(on: root)
        addEECStone(on: root)
        addEECSoil(on: root)
        addEECCloth(on: root)
        addEECBase(on: root)
        addEECShadow(on: root)
        polishSoftButtSpliceMossCrestMaterials(on: root)
    }

    private static func addEECBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEECBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEECBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softButtSpliceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEECStems(on root: SCNNode) {
        if root.childNode(withName: "htEECStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEECStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softButtSpliceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEECLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEECLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEECLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softButtSpliceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEECBees(on root: SCNNode) {
        if root.childNode(withName: "htEECBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEECBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softButtSpliceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEECDew(on root: SCNNode) {
        if root.childNode(withName: "htEECDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEECDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softButtSpliceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEECGrass(on root: SCNNode) {
        if root.childNode(withName: "htEECGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEECGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softButtSpliceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEECButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEECButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEECButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softButtSpliceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEECStone(on root: SCNNode) {
        if root.childNode(withName: "htEECStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEECStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softButtSpliceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEECSoil(on root: SCNNode) {
        if root.childNode(withName: "htEECSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEECSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softButtSpliceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEECCloth(on root: SCNNode) {
        if root.childNode(withName: "htEECCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEECCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softButtSpliceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEECBase(on root: SCNNode) {
        if root.childNode(withName: "htEECBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEECBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softButtSpliceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEECShadow(on root: SCNNode) {
        if root.childNode(withName: "htEECShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEECShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softButtSpliceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButtSpliceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
