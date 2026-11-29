import SceneKit
import UIKit

/// Soft HT SoftOutriderBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOutriderBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGJOBlooms(on: root)
        addGJOStems(on: root)
        addGJOLeaves(on: root)
        addGJOBees(on: root)
        addGJODew(on: root)
        addGJOGrass(on: root)
        addGJOButterfly(on: root)
        addGJOStone(on: root)
        addGJOSoil(on: root)
        addGJOCloth(on: root)
        addGJOBase(on: root)
        addGJOShadow(on: root)
        polishSoftOutriderBarnMossCrestMaterials(on: root)
    }

    private static func addGJOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGJOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOutriderBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJOStems(on root: SCNNode) {
        if root.childNode(withName: "htGJOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOutriderBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGJOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOutriderBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGJOBees(on root: SCNNode) {
        if root.childNode(withName: "htGJOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOutriderBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJODew(on root: SCNNode) {
        if root.childNode(withName: "htGJODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOutriderBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGJOGrass(on root: SCNNode) {
        if root.childNode(withName: "htGJOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOutriderBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGJOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGJOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOutriderBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJOStone(on root: SCNNode) {
        if root.childNode(withName: "htGJOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOutriderBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJOSoil(on root: SCNNode) {
        if root.childNode(withName: "htGJOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOutriderBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJOCloth(on root: SCNNode) {
        if root.childNode(withName: "htGJOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOutriderBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJOBase(on root: SCNNode) {
        if root.childNode(withName: "htGJOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOutriderBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJOShadow(on root: SCNNode) {
        if root.childNode(withName: "htGJOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOutriderBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOutriderBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
