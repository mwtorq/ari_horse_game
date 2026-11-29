import SceneKit
import UIKit

/// Soft HT SoftEdgeMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKKOBlooms(on: root)
        addKKOStems(on: root)
        addKKOLeaves(on: root)
        addKKOBees(on: root)
        addKKODew(on: root)
        addKKOGrass(on: root)
        addKKOButterfly(on: root)
        addKKOStone(on: root)
        addKKOSoil(on: root)
        addKKOCloth(on: root)
        addKKOBase(on: root)
        addKKOShadow(on: root)
        polishSoftEdgeMountBarnMossCrestMaterials(on: root)
    }

    private static func addKKOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKKOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKOStems(on root: SCNNode) {
        if root.childNode(withName: "htKKOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKKOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKKOBees(on root: SCNNode) {
        if root.childNode(withName: "htKKOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKODew(on root: SCNNode) {
        if root.childNode(withName: "htKKODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKKOGrass(on root: SCNNode) {
        if root.childNode(withName: "htKKOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKKOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKKOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKOStone(on root: SCNNode) {
        if root.childNode(withName: "htKKOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKOSoil(on root: SCNNode) {
        if root.childNode(withName: "htKKOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEdgeMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKOCloth(on root: SCNNode) {
        if root.childNode(withName: "htKKOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEdgeMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKOBase(on root: SCNNode) {
        if root.childNode(withName: "htKKOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEdgeMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKOShadow(on root: SCNNode) {
        if root.childNode(withName: "htKKOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEdgeMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
