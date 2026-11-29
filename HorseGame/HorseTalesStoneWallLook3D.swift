import SceneKit
import UIKit

/// Soft HT stonewall accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesStoneWallLook3D {

    static func applyAll(on root: SCNNode) {
        addWall(on: root)
        addCapstones(on: root)
        addMoss(on: root)
        addLoose(on: root)
        addStyle(on: root)
        addIvy(on: root)
        addLichen(on: root)
        addEndPier(on: root)
        addGap(on: root)
        addPath(on: root)
        addFern(on: root)
        addMarker(on: root)
        polishStoneWallMaterials(on: root)
    }

    private static func addWall(on root: SCNNode) {
        if root.childNode(withName: "htStoneWall", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStoneWall"
        let p = WorldCoords3D.place(.lawn)
        let w = GeometryKit3D.dryStoneWall()
        w.position = SCNVector3(p.x - 4.0, 0, p.z + 5.5)
        group.addChildNode(w)
        root.addChildNode(group)
    }

    private static func addCapstones(on root: SCNNode) {
        if root.childNode(withName: "htWallCaps", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWallCaps"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<6 {
            let c = GeometryKit3D.wallCapstone(index: i)
            c.position = SCNVector3(p.x - 6.0 + Float(i) * 0.7, 0.85, p.z + 5.5)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addMoss(on root: SCNNode) {
        if root.childNode(withName: "htWallMoss", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWallMoss"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let m = GeometryKit3D.wallMossPatch(index: i)
            m.position = SCNVector3(p.x - 5.5 + Float(i) * 0.9, 0.4, p.z + 5.7)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    }

    private static func addLoose(on root: SCNNode) {
        if root.childNode(withName: "htLooseStones", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLooseStones"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let s = GeometryKit3D.looseWallStone(index: i)
            s.position = SCNVector3(p.x - 3.5 + Float(i) * 0.4, 0, p.z + 5.0)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addStyle(on root: SCNNode) {
        if root.childNode(withName: "htWallStyle", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWallStyle"
        let p = WorldCoords3D.place(.lawn)
        let st = GeometryKit3D.wallStileSteps()
        st.position = SCNVector3(p.x - 4.0, 0, p.z + 5.0)
        group.addChildNode(st)
        root.addChildNode(group)
    }

    private static func addIvy(on root: SCNNode) {
        if root.childNode(withName: "htWallIvy", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWallIvy"
        let p = WorldCoords3D.place(.lawn)
        let ivy = GeometryKit3D.wallIvyCascade()
        ivy.position = SCNVector3(p.x - 5.0, 0.5, p.z + 5.6)
        group.addChildNode(ivy)
        root.addChildNode(group)
    }

    private static func addLichen(on root: SCNNode) {
        if root.childNode(withName: "htWallLichen", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWallLichen"
        let p = WorldCoords3D.place(.lawn)
        let l = GeometryKit3D.wallLichenPatch()
        l.position = SCNVector3(p.x - 6.2, 0.6, p.z + 5.55)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addEndPier(on root: SCNNode) {
        if root.childNode(withName: "htWallPier", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWallPier"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let pier = GeometryKit3D.wallEndPier()
            pier.position = SCNVector3(p.x - 6.5 + Float(i) * 5.0, 0, p.z + 5.5)
            group.addChildNode(pier)
        }
        root.addChildNode(group)
    }

    private static func addGap(on root: SCNNode) {
        if root.childNode(withName: "htWallGap", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWallGap"
        let p = WorldCoords3D.place(.lawn)
        let g = GeometryKit3D.wallSheepGap()
        g.position = SCNVector3(p.x - 2.5, 0, p.z + 5.5)
        group.addChildNode(g)
        root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htWallPath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWallPath"
        let p = WorldCoords3D.place(.lawn)
        let path = GeometryKit3D.wallBesidePath()
        path.position = SCNVector3(p.x - 4.0, 0.02, p.z + 4.8)
        group.addChildNode(path)
        root.addChildNode(group)
    }

    private static func addFern(on root: SCNNode) {
        if root.childNode(withName: "htWallFern", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWallFern"
        let p = WorldCoords3D.place(.lawn)
        let f = GeometryKit3D.birdBathFern()
        f.position = SCNVector3(p.x - 3.0, 0, p.z + 5.2)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addMarker(on root: SCNNode) {
        if root.childNode(withName: "htWallMarker", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWallMarker"
        let p = WorldCoords3D.place(.lawn)
        let m = GeometryKit3D.wallBoundaryMarker()
        m.position = SCNVector3(p.x - 6.8, 0, p.z + 5.5)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func polishStoneWallMaterials(on root: SCNNode) {
        let names = [
            "htStoneWall", "htWallCaps", "htWallMoss", "htLooseStones",
            "htWallStyle", "htWallIvy", "htWallLichen", "htWallPier",
            "htWallGap", "htWallPath", "htWallFern", "htWallMarker",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    mat.roughness.contents = NSNumber(value: 0.9)
                    mat.metalness.contents = NSNumber(value: 0.04)
                }
            }
        }
    }
}
