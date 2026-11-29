import SceneKit
import UIKit

/// Soft HT SoftBushCloverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBushCloverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAABBlooms(on: root)
        addAABStems(on: root)
        addAABLeaves(on: root)
        addAABBees(on: root)
        addAABDew(on: root)
        addAABGrass(on: root)
        addAABButterfly(on: root)
        addAABStone(on: root)
        addAABSoil(on: root)
        addAABCloth(on: root)
        addAABBase(on: root)
        addAABShadow(on: root)
        polishSoftBushCloverMossCrestMaterials(on: root)
    }

    private static func addAABBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAABBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAABBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBushCloverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAABStems(on root: SCNNode) {
        if root.childNode(withName: "htAABStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAABStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBushCloverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAABLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAABLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAABLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBushCloverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAABBees(on root: SCNNode) {
        if root.childNode(withName: "htAABBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAABBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBushCloverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAABDew(on root: SCNNode) {
        if root.childNode(withName: "htAABDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAABDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBushCloverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAABGrass(on root: SCNNode) {
        if root.childNode(withName: "htAABGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAABGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBushCloverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAABButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAABButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAABButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBushCloverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAABStone(on root: SCNNode) {
        if root.childNode(withName: "htAABStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAABStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBushCloverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAABSoil(on root: SCNNode) {
        if root.childNode(withName: "htAABSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAABSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBushCloverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAABCloth(on root: SCNNode) {
        if root.childNode(withName: "htAABCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAABCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBushCloverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAABBase(on root: SCNNode) {
        if root.childNode(withName: "htAABBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAABBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBushCloverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAABShadow(on root: SCNNode) {
        if root.childNode(withName: "htAABShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAABShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBushCloverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBushCloverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
