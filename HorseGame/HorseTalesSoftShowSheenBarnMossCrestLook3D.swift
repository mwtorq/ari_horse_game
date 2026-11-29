import SceneKit
import UIKit

/// Soft HT SoftShowSheenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShowSheenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFGABlooms(on: root)
        addFGAStems(on: root)
        addFGALeaves(on: root)
        addFGABees(on: root)
        addFGADew(on: root)
        addFGAGrass(on: root)
        addFGAButterfly(on: root)
        addFGAStone(on: root)
        addFGASoil(on: root)
        addFGACloth(on: root)
        addFGABase(on: root)
        addFGAShadow(on: root)
        polishSoftShowSheenBarnMossCrestMaterials(on: root)
    }

    private static func addFGABlooms(on root: SCNNode) {
        if root.childNode(withName: "htFGABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShowSheenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGAStems(on root: SCNNode) {
        if root.childNode(withName: "htFGAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShowSheenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGALeaves(on root: SCNNode) {
        if root.childNode(withName: "htFGALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShowSheenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFGABees(on root: SCNNode) {
        if root.childNode(withName: "htFGABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShowSheenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGADew(on root: SCNNode) {
        if root.childNode(withName: "htFGADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShowSheenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFGAGrass(on root: SCNNode) {
        if root.childNode(withName: "htFGAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShowSheenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFGAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFGAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShowSheenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGAStone(on root: SCNNode) {
        if root.childNode(withName: "htFGAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShowSheenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGASoil(on root: SCNNode) {
        if root.childNode(withName: "htFGASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShowSheenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGACloth(on root: SCNNode) {
        if root.childNode(withName: "htFGACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShowSheenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGABase(on root: SCNNode) {
        if root.childNode(withName: "htFGABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShowSheenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGAShadow(on root: SCNNode) {
        if root.childNode(withName: "htFGAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShowSheenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShowSheenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
