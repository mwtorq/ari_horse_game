import SceneKit
import UIKit

/// Soft HT SoftBilletStrapBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBilletStrapBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFJMBlooms(on: root)
        addFJMStems(on: root)
        addFJMLeaves(on: root)
        addFJMBees(on: root)
        addFJMDew(on: root)
        addFJMGrass(on: root)
        addFJMButterfly(on: root)
        addFJMStone(on: root)
        addFJMSoil(on: root)
        addFJMCloth(on: root)
        addFJMBase(on: root)
        addFJMShadow(on: root)
        polishSoftBilletStrapBarnMossCrestMaterials(on: root)
    }

    private static func addFJMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFJMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBilletStrapBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJMStems(on root: SCNNode) {
        if root.childNode(withName: "htFJMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBilletStrapBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFJMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBilletStrapBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFJMBees(on root: SCNNode) {
        if root.childNode(withName: "htFJMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBilletStrapBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJMDew(on root: SCNNode) {
        if root.childNode(withName: "htFJMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBilletStrapBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFJMGrass(on root: SCNNode) {
        if root.childNode(withName: "htFJMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBilletStrapBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFJMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFJMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBilletStrapBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJMStone(on root: SCNNode) {
        if root.childNode(withName: "htFJMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBilletStrapBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJMSoil(on root: SCNNode) {
        if root.childNode(withName: "htFJMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBilletStrapBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJMCloth(on root: SCNNode) {
        if root.childNode(withName: "htFJMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBilletStrapBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJMBase(on root: SCNNode) {
        if root.childNode(withName: "htFJMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBilletStrapBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJMShadow(on root: SCNNode) {
        if root.childNode(withName: "htFJMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBilletStrapBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBilletStrapBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
