import SceneKit
import UIKit

/// Soft HT SoftCoalShedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoalShedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAROBlooms(on: root)
        addAROStems(on: root)
        addAROLeaves(on: root)
        addAROBees(on: root)
        addARODew(on: root)
        addAROGrass(on: root)
        addAROButterfly(on: root)
        addAROStone(on: root)
        addAROSoil(on: root)
        addAROCloth(on: root)
        addAROBase(on: root)
        addAROShadow(on: root)
        polishSoftCoalShedMossCrestMaterials(on: root)
    }

    private static func addAROBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAROBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAROBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoalShedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAROStems(on root: SCNNode) {
        if root.childNode(withName: "htAROStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAROStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoalShedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAROLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAROLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAROLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoalShedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAROBees(on root: SCNNode) {
        if root.childNode(withName: "htAROBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAROBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoalShedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARODew(on root: SCNNode) {
        if root.childNode(withName: "htARODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoalShedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAROGrass(on root: SCNNode) {
        if root.childNode(withName: "htAROGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAROGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoalShedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAROButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAROButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAROButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoalShedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAROStone(on root: SCNNode) {
        if root.childNode(withName: "htAROStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAROStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoalShedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAROSoil(on root: SCNNode) {
        if root.childNode(withName: "htAROSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAROSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoalShedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAROCloth(on root: SCNNode) {
        if root.childNode(withName: "htAROCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAROCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoalShedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAROBase(on root: SCNNode) {
        if root.childNode(withName: "htAROBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAROBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoalShedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAROShadow(on root: SCNNode) {
        if root.childNode(withName: "htAROShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAROShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoalShedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoalShedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
