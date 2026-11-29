import SceneKit
import UIKit

/// Soft HT SoftPonyRugBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPonyRugBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFZSBlooms(on: root)
        addFZSStems(on: root)
        addFZSLeaves(on: root)
        addFZSBees(on: root)
        addFZSDew(on: root)
        addFZSGrass(on: root)
        addFZSButterfly(on: root)
        addFZSStone(on: root)
        addFZSSoil(on: root)
        addFZSCloth(on: root)
        addFZSBase(on: root)
        addFZSShadow(on: root)
        polishSoftPonyRugBarnMossCrestMaterials(on: root)
    }

    private static func addFZSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFZSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPonyRugBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZSStems(on root: SCNNode) {
        if root.childNode(withName: "htFZSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPonyRugBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFZSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPonyRugBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFZSBees(on root: SCNNode) {
        if root.childNode(withName: "htFZSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPonyRugBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZSDew(on root: SCNNode) {
        if root.childNode(withName: "htFZSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPonyRugBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFZSGrass(on root: SCNNode) {
        if root.childNode(withName: "htFZSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPonyRugBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFZSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFZSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPonyRugBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZSStone(on root: SCNNode) {
        if root.childNode(withName: "htFZSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPonyRugBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZSSoil(on root: SCNNode) {
        if root.childNode(withName: "htFZSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPonyRugBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZSCloth(on root: SCNNode) {
        if root.childNode(withName: "htFZSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPonyRugBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZSBase(on root: SCNNode) {
        if root.childNode(withName: "htFZSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPonyRugBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZSShadow(on root: SCNNode) {
        if root.childNode(withName: "htFZSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPonyRugBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPonyRugBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
