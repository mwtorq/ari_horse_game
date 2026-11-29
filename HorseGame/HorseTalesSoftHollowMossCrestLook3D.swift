import SceneKit
import UIKit

/// Soft HT SoftHollowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHollowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHomBlooms(on: root)
        addHomStems(on: root)
        addHomLeaves(on: root)
        addHomBees(on: root)
        addHomDew(on: root)
        addHomGrass(on: root)
        addHomButterfly(on: root)
        addHomStone(on: root)
        addHomSoil(on: root)
        addHomCloth(on: root)
        addHomBase(on: root)
        addHomShadow(on: root)
        polishSoftHollowMossCrestMaterials(on: root)
    }

    private static func addHomBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHomBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHomBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHollowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHomStems(on root: SCNNode) {
        if root.childNode(withName: "htHomStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHomStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHollowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHomLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHomLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHomLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHollowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHomBees(on root: SCNNode) {
        if root.childNode(withName: "htHomBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHomBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHollowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHomDew(on root: SCNNode) {
        if root.childNode(withName: "htHomDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHomDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHollowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHomGrass(on root: SCNNode) {
        if root.childNode(withName: "htHomGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHomGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHollowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHomButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHomButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHomButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHollowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHomStone(on root: SCNNode) {
        if root.childNode(withName: "htHomStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHomStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHollowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHomSoil(on root: SCNNode) {
        if root.childNode(withName: "htHomSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHomSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHollowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHomCloth(on root: SCNNode) {
        if root.childNode(withName: "htHomCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHomCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHollowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHomBase(on root: SCNNode) {
        if root.childNode(withName: "htHomBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHomBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHollowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHomShadow(on root: SCNNode) {
        if root.childNode(withName: "htHomShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHomShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHollowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHollowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
