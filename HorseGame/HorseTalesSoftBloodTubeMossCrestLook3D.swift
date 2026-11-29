import SceneKit
import UIKit

/// Soft HT SoftBloodTubeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBloodTubeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCLCBlooms(on: root)
        addCLCStems(on: root)
        addCLCLeaves(on: root)
        addCLCBees(on: root)
        addCLCDew(on: root)
        addCLCGrass(on: root)
        addCLCButterfly(on: root)
        addCLCStone(on: root)
        addCLCSoil(on: root)
        addCLCCloth(on: root)
        addCLCBase(on: root)
        addCLCShadow(on: root)
        polishSoftBloodTubeMossCrestMaterials(on: root)
    }

    private static func addCLCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCLCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBloodTubeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLCStems(on root: SCNNode) {
        if root.childNode(withName: "htCLCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBloodTubeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCLCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBloodTubeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCLCBees(on root: SCNNode) {
        if root.childNode(withName: "htCLCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBloodTubeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLCDew(on root: SCNNode) {
        if root.childNode(withName: "htCLCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBloodTubeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCLCGrass(on root: SCNNode) {
        if root.childNode(withName: "htCLCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBloodTubeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCLCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCLCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBloodTubeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLCStone(on root: SCNNode) {
        if root.childNode(withName: "htCLCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBloodTubeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLCSoil(on root: SCNNode) {
        if root.childNode(withName: "htCLCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBloodTubeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLCCloth(on root: SCNNode) {
        if root.childNode(withName: "htCLCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBloodTubeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLCBase(on root: SCNNode) {
        if root.childNode(withName: "htCLCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBloodTubeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLCShadow(on root: SCNNode) {
        if root.childNode(withName: "htCLCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBloodTubeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBloodTubeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
