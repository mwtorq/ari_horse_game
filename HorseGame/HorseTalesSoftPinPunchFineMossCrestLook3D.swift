import SceneKit
import UIKit

/// Soft HT SoftPinPunchFineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPinPunchFineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEFCBlooms(on: root)
        addEFCStems(on: root)
        addEFCLeaves(on: root)
        addEFCBees(on: root)
        addEFCDew(on: root)
        addEFCGrass(on: root)
        addEFCButterfly(on: root)
        addEFCStone(on: root)
        addEFCSoil(on: root)
        addEFCCloth(on: root)
        addEFCBase(on: root)
        addEFCShadow(on: root)
        polishSoftPinPunchFineMossCrestMaterials(on: root)
    }

    private static func addEFCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEFCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPinPunchFineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFCStems(on root: SCNNode) {
        if root.childNode(withName: "htEFCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPinPunchFineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEFCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPinPunchFineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEFCBees(on root: SCNNode) {
        if root.childNode(withName: "htEFCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPinPunchFineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFCDew(on root: SCNNode) {
        if root.childNode(withName: "htEFCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPinPunchFineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEFCGrass(on root: SCNNode) {
        if root.childNode(withName: "htEFCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPinPunchFineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEFCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEFCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPinPunchFineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFCStone(on root: SCNNode) {
        if root.childNode(withName: "htEFCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPinPunchFineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFCSoil(on root: SCNNode) {
        if root.childNode(withName: "htEFCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPinPunchFineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFCCloth(on root: SCNNode) {
        if root.childNode(withName: "htEFCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPinPunchFineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFCBase(on root: SCNNode) {
        if root.childNode(withName: "htEFCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPinPunchFineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFCShadow(on root: SCNNode) {
        if root.childNode(withName: "htEFCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPinPunchFineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPinPunchFineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
