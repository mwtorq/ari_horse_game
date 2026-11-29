import SceneKit
import UIKit

/// Soft HT SoftSaddleSeatBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleSeatBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHOZBlooms(on: root)
        addHOZStems(on: root)
        addHOZLeaves(on: root)
        addHOZBees(on: root)
        addHOZDew(on: root)
        addHOZGrass(on: root)
        addHOZButterfly(on: root)
        addHOZStone(on: root)
        addHOZSoil(on: root)
        addHOZCloth(on: root)
        addHOZBase(on: root)
        addHOZShadow(on: root)
        polishSoftSaddleSeatBarnMossCrestMaterials(on: root)
    }

    private static func addHOZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHOZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleSeatBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOZStems(on root: SCNNode) {
        if root.childNode(withName: "htHOZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleSeatBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHOZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleSeatBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHOZBees(on root: SCNNode) {
        if root.childNode(withName: "htHOZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleSeatBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOZDew(on root: SCNNode) {
        if root.childNode(withName: "htHOZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleSeatBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHOZGrass(on root: SCNNode) {
        if root.childNode(withName: "htHOZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleSeatBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHOZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHOZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleSeatBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOZStone(on root: SCNNode) {
        if root.childNode(withName: "htHOZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleSeatBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOZSoil(on root: SCNNode) {
        if root.childNode(withName: "htHOZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddleSeatBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOZCloth(on root: SCNNode) {
        if root.childNode(withName: "htHOZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddleSeatBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOZBase(on root: SCNNode) {
        if root.childNode(withName: "htHOZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddleSeatBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOZShadow(on root: SCNNode) {
        if root.childNode(withName: "htHOZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddleSeatBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleSeatBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
