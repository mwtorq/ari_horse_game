import SceneKit
import UIKit

/// Soft HT SoftBendingForkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBendingForkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCDXBlooms(on: root)
        addCDXStems(on: root)
        addCDXLeaves(on: root)
        addCDXBees(on: root)
        addCDXDew(on: root)
        addCDXGrass(on: root)
        addCDXButterfly(on: root)
        addCDXStone(on: root)
        addCDXSoil(on: root)
        addCDXCloth(on: root)
        addCDXBase(on: root)
        addCDXShadow(on: root)
        polishSoftBendingForkMossCrestMaterials(on: root)
    }

    private static func addCDXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCDXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDXBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBendingForkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDXStems(on root: SCNNode) {
        if root.childNode(withName: "htCDXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDXStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBendingForkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCDXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDXLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBendingForkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCDXBees(on root: SCNNode) {
        if root.childNode(withName: "htCDXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDXBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBendingForkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDXDew(on root: SCNNode) {
        if root.childNode(withName: "htCDXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDXDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBendingForkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCDXGrass(on root: SCNNode) {
        if root.childNode(withName: "htCDXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDXGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBendingForkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCDXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCDXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDXButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBendingForkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDXStone(on root: SCNNode) {
        if root.childNode(withName: "htCDXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDXStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBendingForkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDXSoil(on root: SCNNode) {
        if root.childNode(withName: "htCDXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDXSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBendingForkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDXCloth(on root: SCNNode) {
        if root.childNode(withName: "htCDXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDXCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBendingForkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDXBase(on root: SCNNode) {
        if root.childNode(withName: "htCDXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDXBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBendingForkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDXShadow(on root: SCNNode) {
        if root.childNode(withName: "htCDXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDXShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBendingForkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBendingForkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
