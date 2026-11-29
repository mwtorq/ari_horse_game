import SceneKit
import UIKit

/// Soft HT SoftEyeMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKFQBlooms(on: root)
        addKFQStems(on: root)
        addKFQLeaves(on: root)
        addKFQBees(on: root)
        addKFQDew(on: root)
        addKFQGrass(on: root)
        addKFQButterfly(on: root)
        addKFQStone(on: root)
        addKFQSoil(on: root)
        addKFQCloth(on: root)
        addKFQBase(on: root)
        addKFQShadow(on: root)
        polishSoftEyeMountBarnMossCrestMaterials(on: root)
    }

    private static func addKFQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKFQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFQStems(on root: SCNNode) {
        if root.childNode(withName: "htKFQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKFQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKFQBees(on root: SCNNode) {
        if root.childNode(withName: "htKFQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFQDew(on root: SCNNode) {
        if root.childNode(withName: "htKFQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKFQGrass(on root: SCNNode) {
        if root.childNode(withName: "htKFQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKFQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKFQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFQStone(on root: SCNNode) {
        if root.childNode(withName: "htKFQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFQSoil(on root: SCNNode) {
        if root.childNode(withName: "htKFQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEyeMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFQCloth(on root: SCNNode) {
        if root.childNode(withName: "htKFQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEyeMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFQBase(on root: SCNNode) {
        if root.childNode(withName: "htKFQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEyeMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFQShadow(on root: SCNNode) {
        if root.childNode(withName: "htKFQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEyeMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
