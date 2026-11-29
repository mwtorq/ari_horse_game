import SceneKit
import UIKit

/// Soft HT SoftLipGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKKZBlooms(on: root)
        addKKZStems(on: root)
        addKKZLeaves(on: root)
        addKKZBees(on: root)
        addKKZDew(on: root)
        addKKZGrass(on: root)
        addKKZButterfly(on: root)
        addKKZStone(on: root)
        addKKZSoil(on: root)
        addKKZCloth(on: root)
        addKKZBase(on: root)
        addKKZShadow(on: root)
        polishSoftLipGreenBarnMossCrestMaterials(on: root)
    }

    private static func addKKZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKKZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKZStems(on root: SCNNode) {
        if root.childNode(withName: "htKKZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKKZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKKZBees(on root: SCNNode) {
        if root.childNode(withName: "htKKZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKZDew(on root: SCNNode) {
        if root.childNode(withName: "htKKZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKKZGrass(on root: SCNNode) {
        if root.childNode(withName: "htKKZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKKZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKKZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKZStone(on root: SCNNode) {
        if root.childNode(withName: "htKKZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKZSoil(on root: SCNNode) {
        if root.childNode(withName: "htKKZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLipGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKZCloth(on root: SCNNode) {
        if root.childNode(withName: "htKKZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLipGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKZBase(on root: SCNNode) {
        if root.childNode(withName: "htKKZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLipGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKZShadow(on root: SCNNode) {
        if root.childNode(withName: "htKKZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLipGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
