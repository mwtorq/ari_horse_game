import SceneKit
import UIKit

/// Soft HT SoftWildIndigoMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWildIndigoMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAADBlooms(on: root)
        addAADStems(on: root)
        addAADLeaves(on: root)
        addAADBees(on: root)
        addAADDew(on: root)
        addAADGrass(on: root)
        addAADButterfly(on: root)
        addAADStone(on: root)
        addAADSoil(on: root)
        addAADCloth(on: root)
        addAADBase(on: root)
        addAADShadow(on: root)
        polishSoftWildIndigoMossCrestMaterials(on: root)
    }

    private static func addAADBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAADBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAADBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWildIndigoMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAADStems(on root: SCNNode) {
        if root.childNode(withName: "htAADStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAADStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWildIndigoMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAADLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAADLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAADLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWildIndigoMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAADBees(on root: SCNNode) {
        if root.childNode(withName: "htAADBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAADBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWildIndigoMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAADDew(on root: SCNNode) {
        if root.childNode(withName: "htAADDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAADDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWildIndigoMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAADGrass(on root: SCNNode) {
        if root.childNode(withName: "htAADGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAADGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWildIndigoMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAADButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAADButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAADButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWildIndigoMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAADStone(on root: SCNNode) {
        if root.childNode(withName: "htAADStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAADStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWildIndigoMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAADSoil(on root: SCNNode) {
        if root.childNode(withName: "htAADSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAADSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWildIndigoMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAADCloth(on root: SCNNode) {
        if root.childNode(withName: "htAADCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAADCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWildIndigoMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAADBase(on root: SCNNode) {
        if root.childNode(withName: "htAADBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAADBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWildIndigoMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAADShadow(on root: SCNNode) {
        if root.childNode(withName: "htAADShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAADShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWildIndigoMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWildIndigoMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
