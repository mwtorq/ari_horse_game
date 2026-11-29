import SceneKit
import UIKit

/// Soft HT SoftScandaroonPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScandaroonPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBPLBlooms(on: root)
        addBPLStems(on: root)
        addBPLLeaves(on: root)
        addBPLBees(on: root)
        addBPLDew(on: root)
        addBPLGrass(on: root)
        addBPLButterfly(on: root)
        addBPLStone(on: root)
        addBPLSoil(on: root)
        addBPLCloth(on: root)
        addBPLBase(on: root)
        addBPLShadow(on: root)
        polishSoftScandaroonPigeonMossCrestMaterials(on: root)
    }

    private static func addBPLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBPLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPLBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softScandaroonPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPLStems(on root: SCNNode) {
        if root.childNode(withName: "htBPLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPLStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softScandaroonPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBPLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPLLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softScandaroonPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBPLBees(on root: SCNNode) {
        if root.childNode(withName: "htBPLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPLBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softScandaroonPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPLDew(on root: SCNNode) {
        if root.childNode(withName: "htBPLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPLDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softScandaroonPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBPLGrass(on root: SCNNode) {
        if root.childNode(withName: "htBPLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPLGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softScandaroonPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBPLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBPLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPLButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softScandaroonPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPLStone(on root: SCNNode) {
        if root.childNode(withName: "htBPLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPLStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softScandaroonPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPLSoil(on root: SCNNode) {
        if root.childNode(withName: "htBPLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPLSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScandaroonPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPLCloth(on root: SCNNode) {
        if root.childNode(withName: "htBPLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPLCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScandaroonPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPLBase(on root: SCNNode) {
        if root.childNode(withName: "htBPLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPLBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScandaroonPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPLShadow(on root: SCNNode) {
        if root.childNode(withName: "htBPLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPLShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScandaroonPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScandaroonPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
