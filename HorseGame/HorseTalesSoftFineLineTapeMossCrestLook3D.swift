import SceneKit
import UIKit

/// Soft HT SoftFineLineTapeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFineLineTapeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEOSBlooms(on: root)
        addEOSStems(on: root)
        addEOSLeaves(on: root)
        addEOSBees(on: root)
        addEOSDew(on: root)
        addEOSGrass(on: root)
        addEOSButterfly(on: root)
        addEOSStone(on: root)
        addEOSSoil(on: root)
        addEOSCloth(on: root)
        addEOSBase(on: root)
        addEOSShadow(on: root)
        polishSoftFineLineTapeMossCrestMaterials(on: root)
    }

    private static func addEOSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEOSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFineLineTapeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOSStems(on root: SCNNode) {
        if root.childNode(withName: "htEOSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFineLineTapeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEOSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFineLineTapeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEOSBees(on root: SCNNode) {
        if root.childNode(withName: "htEOSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFineLineTapeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOSDew(on root: SCNNode) {
        if root.childNode(withName: "htEOSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFineLineTapeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEOSGrass(on root: SCNNode) {
        if root.childNode(withName: "htEOSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFineLineTapeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEOSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEOSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFineLineTapeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOSStone(on root: SCNNode) {
        if root.childNode(withName: "htEOSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFineLineTapeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOSSoil(on root: SCNNode) {
        if root.childNode(withName: "htEOSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFineLineTapeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOSCloth(on root: SCNNode) {
        if root.childNode(withName: "htEOSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFineLineTapeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOSBase(on root: SCNNode) {
        if root.childNode(withName: "htEOSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFineLineTapeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOSShadow(on root: SCNNode) {
        if root.childNode(withName: "htEOSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFineLineTapeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFineLineTapeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
