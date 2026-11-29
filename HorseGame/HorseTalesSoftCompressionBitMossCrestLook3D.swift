import SceneKit
import UIKit

/// Soft HT SoftCompressionBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCompressionBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDFEBlooms(on: root)
        addDFEStems(on: root)
        addDFELeaves(on: root)
        addDFEBees(on: root)
        addDFEDew(on: root)
        addDFEGrass(on: root)
        addDFEButterfly(on: root)
        addDFEStone(on: root)
        addDFESoil(on: root)
        addDFECloth(on: root)
        addDFEBase(on: root)
        addDFEShadow(on: root)
        polishSoftCompressionBitMossCrestMaterials(on: root)
    }

    private static func addDFEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDFEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCompressionBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFEStems(on root: SCNNode) {
        if root.childNode(withName: "htDFEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCompressionBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFELeaves(on root: SCNNode) {
        if root.childNode(withName: "htDFELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCompressionBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDFEBees(on root: SCNNode) {
        if root.childNode(withName: "htDFEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCompressionBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFEDew(on root: SCNNode) {
        if root.childNode(withName: "htDFEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCompressionBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDFEGrass(on root: SCNNode) {
        if root.childNode(withName: "htDFEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCompressionBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDFEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDFEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCompressionBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFEStone(on root: SCNNode) {
        if root.childNode(withName: "htDFEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCompressionBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFESoil(on root: SCNNode) {
        if root.childNode(withName: "htDFESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCompressionBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFECloth(on root: SCNNode) {
        if root.childNode(withName: "htDFECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCompressionBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFEBase(on root: SCNNode) {
        if root.childNode(withName: "htDFEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCompressionBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFEShadow(on root: SCNNode) {
        if root.childNode(withName: "htDFEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCompressionBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCompressionBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
