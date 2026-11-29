import SceneKit
import UIKit

/// Soft HT SoftBellowsBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBellowsBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCCFBlooms(on: root)
        addCCFStems(on: root)
        addCCFLeaves(on: root)
        addCCFBees(on: root)
        addCCFDew(on: root)
        addCCFGrass(on: root)
        addCCFButterfly(on: root)
        addCCFStone(on: root)
        addCCFSoil(on: root)
        addCCFCloth(on: root)
        addCCFBase(on: root)
        addCCFShadow(on: root)
        polishSoftBellowsBagMossCrestMaterials(on: root)
    }

    private static func addCCFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCCFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCFBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBellowsBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCFStems(on root: SCNNode) {
        if root.childNode(withName: "htCCFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCFStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBellowsBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCCFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCFLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBellowsBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCCFBees(on root: SCNNode) {
        if root.childNode(withName: "htCCFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCFBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBellowsBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCFDew(on root: SCNNode) {
        if root.childNode(withName: "htCCFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCFDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBellowsBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCCFGrass(on root: SCNNode) {
        if root.childNode(withName: "htCCFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCFGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBellowsBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCCFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCCFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCFButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBellowsBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCFStone(on root: SCNNode) {
        if root.childNode(withName: "htCCFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCFStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBellowsBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCFSoil(on root: SCNNode) {
        if root.childNode(withName: "htCCFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCFSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBellowsBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCFCloth(on root: SCNNode) {
        if root.childNode(withName: "htCCFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCFCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBellowsBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCFBase(on root: SCNNode) {
        if root.childNode(withName: "htCCFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCFBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBellowsBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCFShadow(on root: SCNNode) {
        if root.childNode(withName: "htCCFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCFShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBellowsBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBellowsBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
