import SceneKit
import UIKit

/// Soft HT DelphiniumSpike accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesDelphiniumSpikeLook3D {

    static func applyAll(on root: SCNNode) {
        addDlsBlooms(on: root)
        addDlsStems(on: root)
        addDlsLeaves(on: root)
        addDlsBees(on: root)
        addDlsDew(on: root)
        addDlsGrass(on: root)
        addDlsButterfly(on: root)
        addDlsStone(on: root)
        addDlsSoil(on: root)
        addDlsCloth(on: root)
        addDlsBase(on: root)
        addDlsShadow(on: root)
        polishDelphiniumSpikeMaterials(on: root)
    }

    private static func addDlsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDlsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.delphiniumSpikeBloom(index: i)
            b.position = SCNVector3(p.x + 0.75 + Float(i % 4) * 0.12, 0.4, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDlsStems(on root: SCNNode) {
        if root.childNode(withName: "htDlsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.delphiniumSpikeStem(index: i)
            st.position = SCNVector3(p.x + 0.75 + Float(i % 4) * 0.12, 0.2, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDlsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDlsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.delphiniumSpikeLeaf(index: i)
            l.position = SCNVector3(p.x + 0.7 + Float(i) * 0.12, 0.43000000000000005, p.z + -0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDlsBees(on root: SCNNode) {
        if root.childNode(withName: "htDlsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.delphiniumSpikeBee(index: i)
            b.position = SCNVector3(p.x + 0.85 + Float(i) * 0.12, 0.5, p.z + -0.30000000000000004)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDlsDew(on root: SCNNode) {
        if root.childNode(withName: "htDlsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.delphiniumSpikeDew(index: i)
            d.position = SCNVector3(p.x + 0.8 + Float(i) * 0.08, 0.22, p.z + -0.35000000000000003)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDlsGrass(on root: SCNNode) {
        if root.childNode(withName: "htDlsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.delphiniumSpikeGrass(index: i)
            g.position = SCNVector3(p.x + 0.65 + Float(i) * 0.1, 0.42000000000000004, p.z + -0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDlsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDlsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.delphiniumSpikeButterfly(index: i)
            b.position = SCNVector3(p.x + 0.9 + Float(i) * 0.2, 0.56, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDlsStone(on root: SCNNode) {
        if root.childNode(withName: "htDlsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.delphiniumSpikeStone(index: i)
            st.position = SCNVector3(p.x + 0.6 + Float(i) * 0.18, 0.05, p.z + -0.25)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDlsSoil(on root: SCNNode) {
        if root.childNode(withName: "htDlsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let so = GeometryKit3D.delphiniumSpikeSoil()
        so.position = SCNVector3(p.x + 0.9, 0.03, p.z + -0.35000000000000003)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addDlsCloth(on root: SCNNode) {
        if root.childNode(withName: "htDlsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.delphiniumSpikeCloth()
        c.position = SCNVector3(p.x + 0.9, 0.04, p.z + -0.35000000000000003)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addDlsBase(on root: SCNNode) {
        if root.childNode(withName: "htDlsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.delphiniumSpikeBase()
        b.position = SCNVector3(p.x + 0.9, 0.01, p.z + -0.35000000000000003)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addDlsShadow(on root: SCNNode) {
        if root.childNode(withName: "htDlsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.delphiniumSpikeShadow()
        sh.position = SCNVector3(p.x + 0.9, 0.005, p.z + -0.35000000000000003)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishDelphiniumSpikeMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
