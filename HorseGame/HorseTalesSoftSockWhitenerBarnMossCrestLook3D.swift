import SceneKit
import UIKit

/// Soft HT SoftSockWhitenerBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSockWhitenerBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFSYBlooms(on: root)
        addFSYStems(on: root)
        addFSYLeaves(on: root)
        addFSYBees(on: root)
        addFSYDew(on: root)
        addFSYGrass(on: root)
        addFSYButterfly(on: root)
        addFSYStone(on: root)
        addFSYSoil(on: root)
        addFSYCloth(on: root)
        addFSYBase(on: root)
        addFSYShadow(on: root)
        polishSoftSockWhitenerBarnMossCrestMaterials(on: root)
    }

    private static func addFSYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFSYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSockWhitenerBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSYStems(on root: SCNNode) {
        if root.childNode(withName: "htFSYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSockWhitenerBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFSYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSockWhitenerBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFSYBees(on root: SCNNode) {
        if root.childNode(withName: "htFSYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSockWhitenerBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSYDew(on root: SCNNode) {
        if root.childNode(withName: "htFSYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSockWhitenerBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFSYGrass(on root: SCNNode) {
        if root.childNode(withName: "htFSYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSockWhitenerBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFSYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFSYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSockWhitenerBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSYStone(on root: SCNNode) {
        if root.childNode(withName: "htFSYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSockWhitenerBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSYSoil(on root: SCNNode) {
        if root.childNode(withName: "htFSYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSockWhitenerBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSYCloth(on root: SCNNode) {
        if root.childNode(withName: "htFSYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSockWhitenerBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSYBase(on root: SCNNode) {
        if root.childNode(withName: "htFSYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSockWhitenerBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSYShadow(on root: SCNNode) {
        if root.childNode(withName: "htFSYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSockWhitenerBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSockWhitenerBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
