import SceneKit
import UIKit

/// Soft HT SoftBootClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIFSBlooms(on: root)
        addIFSStems(on: root)
        addIFSLeaves(on: root)
        addIFSBees(on: root)
        addIFSDew(on: root)
        addIFSGrass(on: root)
        addIFSButterfly(on: root)
        addIFSStone(on: root)
        addIFSSoil(on: root)
        addIFSCloth(on: root)
        addIFSBase(on: root)
        addIFSShadow(on: root)
        polishSoftBootClockBarnMossCrestMaterials(on: root)
    }

    private static func addIFSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIFSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFSStems(on root: SCNNode) {
        if root.childNode(withName: "htIFSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIFSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIFSBees(on root: SCNNode) {
        if root.childNode(withName: "htIFSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFSDew(on root: SCNNode) {
        if root.childNode(withName: "htIFSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIFSGrass(on root: SCNNode) {
        if root.childNode(withName: "htIFSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIFSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIFSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFSStone(on root: SCNNode) {
        if root.childNode(withName: "htIFSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFSSoil(on root: SCNNode) {
        if root.childNode(withName: "htIFSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFSCloth(on root: SCNNode) {
        if root.childNode(withName: "htIFSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFSBase(on root: SCNNode) {
        if root.childNode(withName: "htIFSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFSShadow(on root: SCNNode) {
        if root.childNode(withName: "htIFSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
