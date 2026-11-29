import SceneKit
import UIKit

/// Soft HT SoftLibraryShelfMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLibraryShelfMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFsiBlooms(on: root)
        addFsiStems(on: root)
        addFsiLeaves(on: root)
        addFsiBees(on: root)
        addFsiDew(on: root)
        addFsiGrass(on: root)
        addFsiButterfly(on: root)
        addFsiStone(on: root)
        addFsiSoil(on: root)
        addFsiCloth(on: root)
        addFsiBase(on: root)
        addFsiShadow(on: root)
        polishSoftLibraryShelfMossCrestMaterials(on: root)
    }

    private static func addFsiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFsiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFsiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLibraryShelfMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFsiStems(on root: SCNNode) {
        if root.childNode(withName: "htFsiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFsiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLibraryShelfMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFsiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFsiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFsiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLibraryShelfMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFsiBees(on root: SCNNode) {
        if root.childNode(withName: "htFsiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFsiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLibraryShelfMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFsiDew(on root: SCNNode) {
        if root.childNode(withName: "htFsiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFsiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLibraryShelfMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFsiGrass(on root: SCNNode) {
        if root.childNode(withName: "htFsiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFsiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLibraryShelfMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFsiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFsiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFsiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLibraryShelfMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFsiStone(on root: SCNNode) {
        if root.childNode(withName: "htFsiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFsiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLibraryShelfMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFsiSoil(on root: SCNNode) {
        if root.childNode(withName: "htFsiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFsiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLibraryShelfMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFsiCloth(on root: SCNNode) {
        if root.childNode(withName: "htFsiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFsiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLibraryShelfMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFsiBase(on root: SCNNode) {
        if root.childNode(withName: "htFsiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFsiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLibraryShelfMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFsiShadow(on root: SCNNode) {
        if root.childNode(withName: "htFsiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFsiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLibraryShelfMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLibraryShelfMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
