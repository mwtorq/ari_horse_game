import SceneKit
import UIKit

/// Soft HT SoftSpoolThreadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolThreadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJniBlooms(on: root)
        addJniStems(on: root)
        addJniLeaves(on: root)
        addJniBees(on: root)
        addJniDew(on: root)
        addJniGrass(on: root)
        addJniButterfly(on: root)
        addJniStone(on: root)
        addJniSoil(on: root)
        addJniCloth(on: root)
        addJniBase(on: root)
        addJniShadow(on: root)
        polishSoftSpoolThreadMossCrestMaterials(on: root)
    }

    private static func addJniBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJniBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJniBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolThreadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJniStems(on root: SCNNode) {
        if root.childNode(withName: "htJniStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJniStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolThreadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJniLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJniLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJniLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolThreadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJniBees(on root: SCNNode) {
        if root.childNode(withName: "htJniBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJniBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolThreadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJniDew(on root: SCNNode) {
        if root.childNode(withName: "htJniDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJniDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolThreadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJniGrass(on root: SCNNode) {
        if root.childNode(withName: "htJniGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJniGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolThreadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJniButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJniButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJniButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolThreadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJniStone(on root: SCNNode) {
        if root.childNode(withName: "htJniStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJniStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolThreadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJniSoil(on root: SCNNode) {
        if root.childNode(withName: "htJniSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJniSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpoolThreadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJniCloth(on root: SCNNode) {
        if root.childNode(withName: "htJniCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJniCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpoolThreadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJniBase(on root: SCNNode) {
        if root.childNode(withName: "htJniBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJniBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpoolThreadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJniShadow(on root: SCNNode) {
        if root.childNode(withName: "htJniShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJniShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpoolThreadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolThreadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
