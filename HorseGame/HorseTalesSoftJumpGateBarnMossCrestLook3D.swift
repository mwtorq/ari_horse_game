import SceneKit
import UIKit

/// Soft HT SoftJumpGateBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpGateBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHECBlooms(on: root)
        addHECStems(on: root)
        addHECLeaves(on: root)
        addHECBees(on: root)
        addHECDew(on: root)
        addHECGrass(on: root)
        addHECButterfly(on: root)
        addHECStone(on: root)
        addHECSoil(on: root)
        addHECCloth(on: root)
        addHECBase(on: root)
        addHECShadow(on: root)
        polishSoftJumpGateBarnMossCrestMaterials(on: root)
    }

    private static func addHECBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHECBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHECBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpGateBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHECStems(on root: SCNNode) {
        if root.childNode(withName: "htHECStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHECStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpGateBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHECLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHECLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHECLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpGateBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHECBees(on root: SCNNode) {
        if root.childNode(withName: "htHECBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHECBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpGateBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHECDew(on root: SCNNode) {
        if root.childNode(withName: "htHECDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHECDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpGateBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHECGrass(on root: SCNNode) {
        if root.childNode(withName: "htHECGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHECGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpGateBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHECButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHECButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHECButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpGateBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHECStone(on root: SCNNode) {
        if root.childNode(withName: "htHECStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHECStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpGateBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHECSoil(on root: SCNNode) {
        if root.childNode(withName: "htHECSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHECSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJumpGateBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHECCloth(on root: SCNNode) {
        if root.childNode(withName: "htHECCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHECCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJumpGateBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHECBase(on root: SCNNode) {
        if root.childNode(withName: "htHECBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHECBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJumpGateBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHECShadow(on root: SCNNode) {
        if root.childNode(withName: "htHECShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHECShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJumpGateBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpGateBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
