import SceneKit
import UIKit

/// Soft HT SoftFlashNosebandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlashNosebandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFISBlooms(on: root)
        addFISStems(on: root)
        addFISLeaves(on: root)
        addFISBees(on: root)
        addFISDew(on: root)
        addFISGrass(on: root)
        addFISButterfly(on: root)
        addFISStone(on: root)
        addFISSoil(on: root)
        addFISCloth(on: root)
        addFISBase(on: root)
        addFISShadow(on: root)
        polishSoftFlashNosebandMossCrestMaterials(on: root)
    }

    private static func addFISBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFISBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFISBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlashNosebandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFISStems(on root: SCNNode) {
        if root.childNode(withName: "htFISStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFISStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlashNosebandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFISLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFISLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFISLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlashNosebandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFISBees(on root: SCNNode) {
        if root.childNode(withName: "htFISBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFISBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlashNosebandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFISDew(on root: SCNNode) {
        if root.childNode(withName: "htFISDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFISDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlashNosebandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFISGrass(on root: SCNNode) {
        if root.childNode(withName: "htFISGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFISGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlashNosebandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFISButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFISButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFISButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlashNosebandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFISStone(on root: SCNNode) {
        if root.childNode(withName: "htFISStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFISStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlashNosebandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFISSoil(on root: SCNNode) {
        if root.childNode(withName: "htFISSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFISSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlashNosebandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFISCloth(on root: SCNNode) {
        if root.childNode(withName: "htFISCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFISCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlashNosebandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFISBase(on root: SCNNode) {
        if root.childNode(withName: "htFISBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFISBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlashNosebandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFISShadow(on root: SCNNode) {
        if root.childNode(withName: "htFISShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFISShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlashNosebandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlashNosebandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
