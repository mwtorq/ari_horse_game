import SceneKit
import UIKit

/// Soft HT SoftTrophyShelfMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyShelfMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addObfBlooms(on: root)
        addObfStems(on: root)
        addObfLeaves(on: root)
        addObfBees(on: root)
        addObfDew(on: root)
        addObfGrass(on: root)
        addObfButterfly(on: root)
        addObfStone(on: root)
        addObfSoil(on: root)
        addObfCloth(on: root)
        addObfBase(on: root)
        addObfShadow(on: root)
        polishSoftTrophyShelfMossCrestMaterials(on: root)
    }

    private static func addObfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htObfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObfBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyShelfMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addObfStems(on root: SCNNode) {
        if root.childNode(withName: "htObfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObfStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyShelfMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addObfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htObfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObfLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyShelfMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addObfBees(on root: SCNNode) {
        if root.childNode(withName: "htObfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObfBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyShelfMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addObfDew(on root: SCNNode) {
        if root.childNode(withName: "htObfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObfDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyShelfMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addObfGrass(on root: SCNNode) {
        if root.childNode(withName: "htObfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObfGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyShelfMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addObfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htObfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObfButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyShelfMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addObfStone(on root: SCNNode) {
        if root.childNode(withName: "htObfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObfStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyShelfMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addObfSoil(on root: SCNNode) {
        if root.childNode(withName: "htObfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObfSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrophyShelfMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addObfCloth(on root: SCNNode) {
        if root.childNode(withName: "htObfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObfCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrophyShelfMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addObfBase(on root: SCNNode) {
        if root.childNode(withName: "htObfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObfBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrophyShelfMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addObfShadow(on root: SCNNode) {
        if root.childNode(withName: "htObfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObfShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrophyShelfMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyShelfMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
