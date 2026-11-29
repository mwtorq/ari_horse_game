import SceneKit
import UIKit

/// Soft HT SoftEdgeTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKKABlooms(on: root)
        addKKAStems(on: root)
        addKKALeaves(on: root)
        addKKABees(on: root)
        addKKADew(on: root)
        addKKAGrass(on: root)
        addKKAButterfly(on: root)
        addKKAStone(on: root)
        addKKASoil(on: root)
        addKKACloth(on: root)
        addKKABase(on: root)
        addKKAShadow(on: root)
        polishSoftEdgeTagBarnMossCrestMaterials(on: root)
    }

    private static func addKKABlooms(on root: SCNNode) {
        if root.childNode(withName: "htKKABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKAStems(on root: SCNNode) {
        if root.childNode(withName: "htKKAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKALeaves(on root: SCNNode) {
        if root.childNode(withName: "htKKALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKKABees(on root: SCNNode) {
        if root.childNode(withName: "htKKABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKADew(on root: SCNNode) {
        if root.childNode(withName: "htKKADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKKAGrass(on root: SCNNode) {
        if root.childNode(withName: "htKKAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKKAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKKAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKAStone(on root: SCNNode) {
        if root.childNode(withName: "htKKAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKASoil(on root: SCNNode) {
        if root.childNode(withName: "htKKASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEdgeTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKACloth(on root: SCNNode) {
        if root.childNode(withName: "htKKACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEdgeTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKABase(on root: SCNNode) {
        if root.childNode(withName: "htKKABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEdgeTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKAShadow(on root: SCNNode) {
        if root.childNode(withName: "htKKAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEdgeTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
