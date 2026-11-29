import SceneKit
import UIKit

/// Soft HT SoftCarriageBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCarriageBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBXDBlooms(on: root)
        addBXDStems(on: root)
        addBXDLeaves(on: root)
        addBXDBees(on: root)
        addBXDDew(on: root)
        addBXDGrass(on: root)
        addBXDButterfly(on: root)
        addBXDStone(on: root)
        addBXDSoil(on: root)
        addBXDCloth(on: root)
        addBXDBase(on: root)
        addBXDShadow(on: root)
        polishSoftCarriageBootMossCrestMaterials(on: root)
    }

    private static func addBXDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBXDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXDBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCarriageBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXDStems(on root: SCNNode) {
        if root.childNode(withName: "htBXDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXDStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCarriageBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBXDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXDLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCarriageBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBXDBees(on root: SCNNode) {
        if root.childNode(withName: "htBXDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXDBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCarriageBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXDDew(on root: SCNNode) {
        if root.childNode(withName: "htBXDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXDDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCarriageBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBXDGrass(on root: SCNNode) {
        if root.childNode(withName: "htBXDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXDGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCarriageBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBXDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBXDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXDButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCarriageBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXDStone(on root: SCNNode) {
        if root.childNode(withName: "htBXDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXDStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCarriageBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXDSoil(on root: SCNNode) {
        if root.childNode(withName: "htBXDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXDSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarriageBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXDCloth(on root: SCNNode) {
        if root.childNode(withName: "htBXDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXDCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarriageBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXDBase(on root: SCNNode) {
        if root.childNode(withName: "htBXDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXDBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarriageBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXDShadow(on root: SCNNode) {
        if root.childNode(withName: "htBXDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXDShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarriageBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCarriageBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
