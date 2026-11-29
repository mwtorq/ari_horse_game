import SceneKit
import UIKit

/// Soft HT SoftBarnLoungeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnLoungeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGPCBlooms(on: root)
        addGPCStems(on: root)
        addGPCLeaves(on: root)
        addGPCBees(on: root)
        addGPCDew(on: root)
        addGPCGrass(on: root)
        addGPCButterfly(on: root)
        addGPCStone(on: root)
        addGPCSoil(on: root)
        addGPCCloth(on: root)
        addGPCBase(on: root)
        addGPCShadow(on: root)
        polishSoftBarnLoungeBarnMossCrestMaterials(on: root)
    }

    private static func addGPCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGPCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnLoungeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPCStems(on root: SCNNode) {
        if root.childNode(withName: "htGPCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnLoungeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGPCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnLoungeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGPCBees(on root: SCNNode) {
        if root.childNode(withName: "htGPCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnLoungeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPCDew(on root: SCNNode) {
        if root.childNode(withName: "htGPCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnLoungeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGPCGrass(on root: SCNNode) {
        if root.childNode(withName: "htGPCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnLoungeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGPCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGPCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnLoungeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPCStone(on root: SCNNode) {
        if root.childNode(withName: "htGPCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnLoungeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPCSoil(on root: SCNNode) {
        if root.childNode(withName: "htGPCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnLoungeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPCCloth(on root: SCNNode) {
        if root.childNode(withName: "htGPCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnLoungeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPCBase(on root: SCNNode) {
        if root.childNode(withName: "htGPCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnLoungeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPCShadow(on root: SCNNode) {
        if root.childNode(withName: "htGPCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnLoungeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnLoungeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
