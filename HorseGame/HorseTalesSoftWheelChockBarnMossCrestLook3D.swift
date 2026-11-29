import SceneKit
import UIKit

/// Soft HT SoftWheelChockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWheelChockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFVCBlooms(on: root)
        addFVCStems(on: root)
        addFVCLeaves(on: root)
        addFVCBees(on: root)
        addFVCDew(on: root)
        addFVCGrass(on: root)
        addFVCButterfly(on: root)
        addFVCStone(on: root)
        addFVCSoil(on: root)
        addFVCCloth(on: root)
        addFVCBase(on: root)
        addFVCShadow(on: root)
        polishSoftWheelChockBarnMossCrestMaterials(on: root)
    }

    private static func addFVCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFVCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWheelChockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVCStems(on root: SCNNode) {
        if root.childNode(withName: "htFVCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWheelChockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFVCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWheelChockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFVCBees(on root: SCNNode) {
        if root.childNode(withName: "htFVCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWheelChockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVCDew(on root: SCNNode) {
        if root.childNode(withName: "htFVCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWheelChockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFVCGrass(on root: SCNNode) {
        if root.childNode(withName: "htFVCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWheelChockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFVCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFVCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWheelChockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVCStone(on root: SCNNode) {
        if root.childNode(withName: "htFVCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWheelChockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVCSoil(on root: SCNNode) {
        if root.childNode(withName: "htFVCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWheelChockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVCCloth(on root: SCNNode) {
        if root.childNode(withName: "htFVCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWheelChockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVCBase(on root: SCNNode) {
        if root.childNode(withName: "htFVCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWheelChockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVCShadow(on root: SCNNode) {
        if root.childNode(withName: "htFVCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWheelChockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWheelChockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
