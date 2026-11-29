import SceneKit
import UIKit

/// Soft HT SoftPelhamBitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPelhamBitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFIDBlooms(on: root)
        addFIDStems(on: root)
        addFIDLeaves(on: root)
        addFIDBees(on: root)
        addFIDDew(on: root)
        addFIDGrass(on: root)
        addFIDButterfly(on: root)
        addFIDStone(on: root)
        addFIDSoil(on: root)
        addFIDCloth(on: root)
        addFIDBase(on: root)
        addFIDShadow(on: root)
        polishSoftPelhamBitBarnMossCrestMaterials(on: root)
    }

    private static func addFIDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFIDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softPelhamBitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIDStems(on root: SCNNode) {
        if root.childNode(withName: "htFIDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softPelhamBitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFIDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softPelhamBitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFIDBees(on root: SCNNode) {
        if root.childNode(withName: "htFIDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softPelhamBitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIDDew(on root: SCNNode) {
        if root.childNode(withName: "htFIDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softPelhamBitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFIDGrass(on root: SCNNode) {
        if root.childNode(withName: "htFIDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softPelhamBitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFIDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFIDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softPelhamBitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIDStone(on root: SCNNode) {
        if root.childNode(withName: "htFIDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softPelhamBitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIDSoil(on root: SCNNode) {
        if root.childNode(withName: "htFIDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPelhamBitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIDCloth(on root: SCNNode) {
        if root.childNode(withName: "htFIDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPelhamBitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIDBase(on root: SCNNode) {
        if root.childNode(withName: "htFIDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPelhamBitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIDShadow(on root: SCNNode) {
        if root.childNode(withName: "htFIDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPelhamBitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPelhamBitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
